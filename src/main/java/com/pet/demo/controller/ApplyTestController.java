package com.pet.demo.controller;


import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.pet.demo.config.Log;
import com.pet.demo.entity.Apply;
import com.pet.demo.entity.Pet;
import com.pet.demo.entity.User;
import com.pet.demo.service.ApplyService;
import com.pet.demo.service.PetService;
import com.pet.demo.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;


@Controller
@RequestMapping("Apply")
public class ApplyTestController {

    @Autowired
    private UserService userService;

    @Autowired
    private ApplyService applyService;

    @Autowired
    private PetService petService;


// 待审核信息的展示
    @GetMapping("/find")
    public String find(Model model, @RequestParam(defaultValue = "1") Integer pageNum,
                       @RequestParam(name = "searchName", required = false) String searchName) {
        model.addAttribute("url", "/Apply/find");
        if (StringUtils.isEmpty(searchName)) {
            PageHelper.startPage(pageNum, 5);
            List<Apply> applies = applyService.findAll("审核中");
            PageInfo<Apply> pageInfo = new PageInfo<>(applies);
            model.addAttribute("pagelist", pageInfo);
            return "apply";
        } else {
            String name = '%' + searchName + '%';
            PageHelper.startPage(pageNum, 5);
            List<Apply> applies = applyService.findByName(name,"审核中");
            PageInfo<Apply> pageInfo = new PageInfo<>(applies);
            model.addAttribute("pagelist", pageInfo);
            return "apply";
        }
    }
//    同意的领养申请
    @GetMapping("/agreePage")
    public String agreePage(Model model, @RequestParam(defaultValue = "1") Integer pageNum,
                       @RequestParam(name = "searchName", required = false) String searchName) {
        model.addAttribute("url", "/Apply/agreePage");
        if (StringUtils.isEmpty(searchName)) {
            PageHelper.startPage(pageNum, 5);
            List<Apply> applies = applyService.findAll("同意领养");
            PageInfo<Apply> pageInfo = new PageInfo<>(applies);
            model.addAttribute("pagelist", pageInfo);
            return "agree";
        } else {
            String name = '%' + searchName + '%';
            PageHelper.startPage(pageNum, 5);
            List<Apply> applies = applyService.findByName(name,"同意领养");
            PageInfo<Apply> pageInfo = new PageInfo<>(applies);
            model.addAttribute("pagelist", pageInfo);
            return "agree";
        }
    }
//    不同意的领养申请
    @GetMapping("/disagreePage")
    public String disagreePage(Model model, @RequestParam(defaultValue = "1") Integer pageNum,
                       @RequestParam(name = "searchName", required = false) String searchName) {
        model.addAttribute("url", "/Apply/disagreePage");
        if (StringUtils.isEmpty(searchName)) {
            PageHelper.startPage(pageNum, 5);
            List<Apply> applies = applyService.findAll("不同意领养");
            PageInfo<Apply> pageInfo = new PageInfo<>(applies);
            model.addAttribute("pagelist", pageInfo);
            return "disagree";
        } else {
            String name = '%' + searchName + '%';
            PageHelper.startPage(pageNum, 5);
            List<Apply> applies = applyService.findByName(name,"不同意领养");
            PageInfo<Apply> pageInfo = new PageInfo<>(applies);
            model.addAttribute("pagelist", pageInfo);
            return "disagree";
        }
    }
//Log是自定义注解，执行AOP操作
    @Log
    @GetMapping("/save/{id}/{petId}")
    @ResponseBody
    public String save(@PathVariable(name = "id") String id,
                       @PathVariable(name = "petId") String petId) {
        User user = userService.findOne(id);
        Pet pet = petService.findOne(petId);
        Apply apply = new Apply();
        apply.setApplyUserName(user.getUserName());
        apply.setApplyUserSex(user.getUserSex());
        apply.setApplyUserAddress(user.getUserAddress());
        apply.setApplyUserTelephone(user.getUserTelephone());
        apply.setApplyUserState(user.getUserState());
        apply.setApplyUserId(id);
        apply.setApplyPetId(petId);
        String now = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
        apply.setApplyTime(now);
        apply.setApplyPetName(pet.getPetName());
        apply.setApplyState("审核中");
        applyService.save(apply);
        String msg = "ok";
        return msg;
    }

    //加上事务注解
//    同意其中一个用户的申请时，自动拒绝其他用户对该宠物的申请
    @Log
    @Transactional
    @GetMapping("/agree/{applyId}/{petId}")
    public String agree(@PathVariable(name = "applyId") String applyId,
                        @PathVariable(name = "petId") String petId) {
        Apply apply = applyService.findOne(applyId);
        apply.setApplyState("同意领养");
        String now = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
        apply.setAuditCompleteTime(now);
        applyService.update(apply);
        Pet pet = petService.findOne(petId);
        pet.setPetState("已被领养");
        petService.update(pet);
        applyService.modify(petId,"审核中");
        return "redirect:/Apply/find";
    }

    @Log
    @GetMapping("/disagree/{applyId}")
    public String disagree(@PathVariable(name = "applyId") String applyId, Model model) {
        model.addAttribute("applyId", applyId);
        return "disagree_reason";
    }

    @Log
    @PostMapping("/disagreeWithReason")
    public String disagreeWithReason(@RequestParam("applyId") String applyId,
                                     @RequestParam("rejectReason") String rejectReason) {
        Apply apply = applyService.findOne(applyId);
        apply.setApplyState("不同意领养");
        apply.setRejectReason(rejectReason);
        String now = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
        apply.setAuditCompleteTime(now);
        applyService.update(apply);
        return "redirect:/Apply/find";
    }

    @Log
    @GetMapping("/view/{applyId}")
    public String viewApply(@PathVariable(name = "applyId") String applyId, Model model) {
        Apply apply = applyService.findOne(applyId);
        if (apply.getAdminViewTime() == null) {
            String now = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
            applyService.updateAdminViewTime(applyId, now);
            apply.setAdminViewTime(now);
        }
        model.addAttribute("apply", apply);
        return "apply_detail";
    }

    @Log
    @PostMapping("/getDetail")
    @ResponseBody
    public String getDetail(@RequestParam("applyId") String applyId) {
        Apply apply = applyService.findOne(applyId);
        StringBuilder html = new StringBuilder();
        html.append("<div class='row'>");
        html.append("<div class='col-md-6'>");
        html.append("<div class='form-group'><label class='font-weight-bold'>宠物名字：</label><span>").append(apply.getApplyPetName()).append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>申请用户：</label><span>").append(apply.getApplyUserName()).append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>用户性别：</label><span>").append(apply.getApplyUserSex()).append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>用户住址：</label><span>").append(apply.getApplyUserAddress()).append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>用户电话：</label><span>").append(apply.getApplyUserTelephone()).append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>领养经历：</label><span>").append(apply.getApplyUserState()).append("</span></div>");
        html.append("</div>");
        html.append("<div class='col-md-6'>");
        html.append("<div class='form-group'><label class='font-weight-bold'>申请时间：</label><span>").append(apply.getApplyTime()).append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>管理员查看时间：</label><span>").append(apply.getAdminViewTime() != null ? apply.getAdminViewTime() : "未查看").append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>审核完成时间：</label><span>").append(apply.getAuditCompleteTime() != null ? apply.getAuditCompleteTime() : "未完成").append("</span></div>");
        html.append("<div class='form-group'><label class='font-weight-bold'>审核状态：</label><span>");
        if (apply.getApplyState().equals("审核中")) {
            html.append("<span class='badge badge-warning'>审核中</span>");
        } else if (apply.getApplyState().equals("同意领养")) {
            html.append("<span class='badge badge-success'>同意</span>");
        } else if (apply.getApplyState().equals("不同意领养")) {
            html.append("<span class='badge badge-danger'>拒绝</span>");
        }
        html.append("</span></div>");
        if (apply.getRejectReason() != null) {
            html.append("<div class='form-group'><label class='font-weight-bold text-danger'>拒绝原因：</label><span>").append(apply.getRejectReason()).append("</span></div>");
        }
        html.append("</div>");
        html.append("</div>");
        return html.toString();
    }
}
