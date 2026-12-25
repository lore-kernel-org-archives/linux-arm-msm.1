Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191234;
	b=MvCSjRWhhAkVbwuI6TYZXYeFeIm8RHRWv8GrbiNXyQv8bU6jdgQFDOBlXpFWMaW4DN5v
	 ighkNXgVbeoWINKkGPrSq0x9bnQQjIprKi3uSOQaq2hS0Nwcd777jspuexXTf81bSG2VO
	 DW7a6u2poBXSLxvJpONISg7sEZcpkU+whuuZFJKDmMqMquYvIf7+nq1K5tk6ujUpUcjT3
	 Sm69KoLg0xaQIg2uDhdHs3lOnUzjeUGHND+a0AmsFVzMguNkrQjtovQVC/33hmQIxrzsx
	 o6qJdG/iQr7Ej3e4myplocfFJBJ7yNZJUyMErLMgFlwmw4PTDv1okaq3ZeHwzeOUNkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4KsTdL0WhEPPxpmVOKdVUz+/DAS3yKCySXTA/Y4MZb4=;
	b=J8gT5Sysbk+l0QHe1/de8v6/eH0vXlQcxHhH52NK3NMRnkhczAx6XOAwhKoOCN92p6Nk
	 1D54c5lf4Ca2h0+oF3kInkx8sAmVIb3vdY6Pl7kxLbTzxQMlCUDwZXLXvUb2dIZhvdRRh
	 PdaLOEd7xLhuGShP6CeKgnKBrxbARDxyxumGYFpgJLSNJTCZDt5UlG5ftGipyKQaennft
	 AFfNbuGydxbWLKmJHKf5vpeYShN+5X3ImfLFPhSaud7kebhd/YsykCGwONpIWeDsgPj3u
	 pV5uYAZYundUJEIp3enzVv4gH803TLvmvo1gscp2fkCZs57QBoKNUDA6wnR612WN1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV0J7J2w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg5BdLu2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0851B606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 09:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0851B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV0J7J2w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg5BdLu2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP865gE731710
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 09:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4KsTdL0WhEPPxpmVOKdVUz+/
	DAS3yKCySXTA/Y4MZb4=; b=JV0J7J2wVBvYs2zqlGDNgttQjJl1tGTKyAQO6tuw
	KYVP6ZvqFg41r6IQoTGsCJKOjou7+pCot2umKuS7P+OX+yKBBT32nXrzwl5Pj3lk
	UhFfO9N4Mri5nMuQc1+ra377fMXaYH6NzX6hvh4qnyPNi5dQ1eUk8bpg2hxg8gz8
	ilqC8T87eNyUnvQmBA6ucequd3KWXJTD0B3h07CrWF0NtqYNGOoic0qVQTGusFVt
	Lijs3+JRkknlUw9JGLdQShQj/3g7tvwBj8ZWdGIqgBZjSEUSB4ZSPbDP03DIZkoA
	QahpRw5MYKuVcVFpKa+o0Ge5didZCGiUHATQP/D1JEWDrA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wgea1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 09:33:53 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3938810eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 01:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798191232; x=1798796032; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4KsTdL0WhEPPxpmVOKdVUz+/DAS3yKCySXTA/Y4MZb4=;
        b=Yg5BdLu2wwmxxXpORATsj54CHlAXcxNpbW0Vij6u8xjyhHUlJFvxGbafwcn2unvs4d
         ahu5K9Wt2dgvCZtYAAgX64JWZ4BH9oW1eaGmHoB5xND7tJ5QSnFoZn56rr4US3Ao9GM7
         HtA7wcGsWo4/rtXgRSKs3zZACjXoP/R2HRglh4NfGAxzvHkkgPfs+gL0R2yp5PwV/7FD
         s7HKnb+GumH91WH4P9ue/jgE+8/QL7OlszPY0MCEUV5GeUBB+SYWvwyUAtjnX/DYcrGE
         7m8qM6JaA8YznTNE82DNuxJMy92M0r+w2ueS/pv+25/8qvq6yIhNS//pheFIcMHUqY1p
         kjcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191232; x=1798796032;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KsTdL0WhEPPxpmVOKdVUz+/DAS3yKCySXTA/Y4MZb4=;
        b=GvpiFUbdpcb7ULIyz6RR9aiClnPVwhfHvOe/es2Ls744T3jbwcDcN2FHFvnVaA04uI
         rkeqPacs1/wFO4NZkuDdWrvS2ltSogTOHQj2yD2MH0EVsSXL8RkKXe1YYUTMoXJZK4by
         b720Dj4++zAKLxKjlj5pKQ7kljF5Kje2ci3wVW1/eAjS8vzW7G2gcS8f9LiE/Af6+g1U
         QOw7sDt3p5tnqNUR9iD+n+VUFF7ZZg/9bxr91BgAZ2J537mS2pUbj/0CoOjLe+gaQpYr
         8hzwBJhL8QN6i06WvnA5lbDIYetYd3v8CHeoKv8gtw5V1MFQrJo0pjY9yqxjMILlussJ
         IRUg==
X-Forwarded-Encrypted: i=1; AL+hErHyP1EdNBMPiyCuQRhNt100v89Ip3ZJr8lNGuyVoshUYohqCC+bj+BRChHwIZ99sZ73nojG13rRX9v5qtOv@vger.kernel.org
X-Gm-Message-State: AB4q+uEIHjYa4Ckl7Vu/SdrIEO7EzPoDGUdEqp00xbzZf86vvvV8YJTf
	0JTwQd3OuISgWlEOQDN1w33pFc8nCxwEg2dO36ha5bgDU+KcOfQyf9GsMvhx6ZyDtagLl9g7QXO
	7BtNrz+PHQBlkCLs/FGFRmcw9i55iOZKlQCe5c0TlsKdWYT5NFhKojm8gWdqDF/SU3VEF
X-Gm-Gg: AZFdTZegZRHIwedGya9yJjQTAR5Sx2UjMIX98VD2kPDJ2gz9pbukTsAW0qrPm6GiA7P
	y355CS3WNZh2ufc/k84jxg2mCHrJhNPZIUL4dw+ybsfEw8O9oaPmPvKKgWAW2j3Z2gkZE1Jeyqo
	SyTf/ta3cU7ReRgBPq9UKOJGPoKrNKzrsa9U2/YjYjtL4aVNhijM3z/AyXM9Ts39QdoYLKJGGvX
	bcx58Ak/pq6FVx4cJkmbxmHH5tjhTOmVGxYnJOv5+cZGzelasHDpSig4lfitYwImrniEk0q+h2+
	DID9Khy0XNL/gnSxFHEP+yPccqaDaSIX6HPuSl1/Mw4yqhsAJfEBsNnc3iJnt/Z3zrbnKemVkXS
	JQcAPp3L5MvZpy3OFzzbC0aZNxVdrPFWcSTEw4i5+piXKp9EilUyaJwvH34q4dQoqvfNavn9BMy
	EE1ukiAtrl1VR47BkQJDnr6UPI71JtPGCe
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr16340329eec.19.1798191232368;
        Fri, 25 Dec 2026 01:33:52 -0800 (PST)
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr16339545eec.19.1798191217706;
        Fri, 25 Dec 2026 01:33:37 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm31252192eec.0.2026.12.25.01.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:33:37 -0800 (PST)
Date: Fri, 25 Dec 2026 01:33:35 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: jens.glathe@oldschoolsolutions.biz
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: qcom: Base vbus override on the next role
Message-ID: <ay44b3cW-8_11pQ9@hu-petche-lv.qualcomm.com>
References: <20261222-usb_dwc3_vbus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-usb_dwc3_vbus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz>
X-Proofpoint-GUID: dsO2NPscrsyR4rK1z43bj5C2Qf3YKdeq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX5olJu3yb6PQp
 AIb4YCHS8UdhEGfBjMyjQxVpmERrcvim8oc5T0I3sl0YnunLV/EiTwAD4qQ1CUsfFcNbcp7a4Gk
 cUTpZ9IdYv2bywMavU2M/u4lla7vsAkAJ+iuEPUdqCXPiXK79wiqCFnuEcJJrfKVd2IIqih01QW
 A0TyhsgQ6O3geuF3F0RHAuuZG5iU63h9xB9gl2/fiA+AcPqhleMVBCp1hCT/RaNcf6WBtr5uLA8
 kROBudCog9vjaLsmEZ9umrlHQiqWeBgUEEci7Hc/Lbej1hWN1CAXlldHrBnej/VhDQGw18Wdp0p
 X4/2bPZLmWi7CP6+KzqykKTS/eFmE7Qh665lc21xeCtrWfV3OOCmI+6+hBCA4yuknKnGADaMK0z
 BIWSYL8BjRpR+HJTytAxVZQRhTf3fsmGvtP8qUXcNAKrNNOkzxI17y5CMKH06l0C7slGi09r0jc
 4PmOafv0TMSZ3QK/tjw==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e3881 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gxl3bz0cAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RSSkt-DQGHFiAgqJt-4A:9
 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: dsO2NPscrsyR4rK1z43bj5C2Qf3YKdeq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfXy3oNgH4Bf52f
 a+B/yhmEiav51w1fglZhd8moKRU5/+JrK9u2ziTQVjjgu28y6uxhO9qJ9Ul6iUajly52+3tUTu8
 8XJT1nhbcM1BtYIVOC31eF4h6AZ22kQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250037

On 26-12-22 21:43:09, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> dwc3_qcom_set_role_notifier() decides whether to set the QSCRATCH vbus
> override from the current role instead of the role being entered. Leaving
> device mode clears it as intended, but any switch away from host or none
> sets it, including none -> host. A dual-role port that enters host mode
> through the role switch then runs xHCI with UTMI_OTG_VBUS_VALID,
> SW_SESSVLD_SEL and LANE0_PWR_PRESENT forced.
> 
> On the X1E001DE devkit with usb_1_ss1 configured as otg, the root hubs
> come up on attach but no connect is ever seen on either the USB 2.0 or
> the USB 3 port, while the same port works with dr_mode = "host".
> 
> Set the override only when entering device mode and clear it for every
> other role, which matches what the commit adding the callback describes.
> 
> Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facilitate runtime suspend")
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

It is better add: Cc: stable@vger.kernel.org
> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index d9f7bfcdc0cd3..484b05cf18875 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -653,10 +653,7 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
>  		return;
>  	}
>  
> -	if (qcom->current_role == USB_ROLE_DEVICE)
> -		dwc3_qcom_vbus_override_enable(qcom, false);
> -	else if (qcom->current_role != USB_ROLE_DEVICE)
> -		dwc3_qcom_vbus_override_enable(qcom, true);
> +	dwc3_qcom_vbus_override_enable(qcom, next_role == USB_ROLE_DEVICE);

Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>

Peter
>  
>  	pm_runtime_mark_last_busy(qcom->dev);
>  	pm_runtime_put_sync(qcom->dev);
> 
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261222-usb_dwc3_vbus_override-79e85719d33e
> 
> Best regards,
> -- 
> Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> 
> 

-- 

Thanks,
Peter Chen
