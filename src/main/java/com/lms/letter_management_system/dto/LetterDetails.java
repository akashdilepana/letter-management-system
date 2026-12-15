package com.lms.letter_management_system.dto;

import java.util.List;
import com.lms.letter_management_system.dto.SlimSelectDTO;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class LetterDetails {
    private Integer id;
    private String sno;
    private String receivedDate;
    private String documentDate;
    private String letterMyNo;
    private String addressTo;
    private Integer addressToId;
    private String sentBy;
    private Integer sentById;
    private String subject;
    private List<String> actionTakenBy;
    private List<Integer> actionTakenByIds;
    private List<SlimSelectDTO> actionTakenByOptions;
    private boolean replyRequired;
    private String replyLetterMyNo;
    private String replyDate;
    private String status;
    private String letterFileUrl;
    private String replyFileUrl;
}
