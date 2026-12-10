Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895670;
	b=ZjXeg8sY6aFA82j40QRic0OtW7kid4zY0qA3OmC1KqADOvTqUHyBsbBtiZNT38VPrpeN
	 zD1Dc9rMayDXgnMsyzn6d1aeRGMNS9hZQlgPE8oezn95yC/0rDq3wqBhm0Szd8eJee4Vi
	 9Fgpx2QI3o1RlYqGJnmwIX1mV0aGU7QVIelsb3VYKrJ35cMfHsZvzx6bSqROZpqfboDX6
	 LNVnZFhRlSnhfosjmb47zNKDMddmaAKkJbdSxknanOKHadwxvo19N+Vem/um4sff+x6kO
	 vFDRCaMka6x56dUeLvTZ5DqHiHzTc78Kt9m7VrJMcXUhWlsSsJ4wnF6tVpDJ4RTc8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
	b=kDTzaQ22K8nlpi5gd7J3egP3mb4iK+TehHqvTbRK9pFx8QCs2EKP1DPJ9MNg5l4ng/Uy
	 f8GrLG6r89juEGf8zc8sQ7fLmzudFcxk+QSBR/Eahz0H8VlR5o1X2lbmqC8go+QhmYtB8
	 UhRv42EZu0tRdO8fb2SnDv+biqd1V9CNE7+HWfmCkV99EceqJ/rkYbDa5I6JRc1lDSEfy
	 pn2lKGeLCMJMVCYKTjYGsAbFyEuVYgpJw6+l2ITe6i9Yfx3nHC555LROictWFeRzMrMRG
	 cgOkSh3OtiGECgBMioKfx46RBh7Mh3GoLSsYzaMRkNBxepxRJ5qZYmSR/GsXd3z2IPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXdirPVC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ozdz36BU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7DB606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7DB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXdirPVC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ozdz36BU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3swps3562842
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:41:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=; b=UXdirPVC4ol89kaE
	3RMY4/sLeII/WbeZLVrQWG59ghrHBQAEJLh8RQD7t/MVO9zA27R1bQeuXHYsSeq4
	vibOoCFaEm8X4j2duyQl4VJn9/qt6IzcFb71p4Mt4XWtTiyipiN0U2dv+SHkAHtX
	uKp3B/VQ0rhahmXecQz7mNN7mzUx0+mAiEtOMhUagRtvgz5UHYs8am1NG2+9Cb/o
	Le1uASv6rv4V03Im6KpJhnrtHquEgiN2zxfbQ4k1zOwozSneQOC6eS4ZhhuvAyz6
	9dK7iL0SDwQpM229Mh376HwuaArYc18gTUISB1TBWWy2M4BceWyUFVUNeQ6Y4d1x
	QBKJxg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbptr08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:41:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so3605901cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 01:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895667; x=1797500467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
        b=Ozdz36BUxeiqU5Qjwp9IM8PLBIrycQyL+s/8k2i5a7umbti+596YYLSYHHcfNuVZlG
         sa8qN0gVuZauV0gZH+HELs7vsNW8fPipT5N+4ClVn9fJD6XEQwYlTwNarLM5EDXVW9le
         oY2yJy/+8BN94PzY1Cpw6Y15RWjtR/PkILPDkTwxydbF58A7bfp8WcLZMVYqtdsEF48f
         rq+rJ13ks5xT19vk/GkGAhgq0WRq8U7F7vtA2XXu3ZIFhNtSS87gjWwuLO3UKYwBuv9k
         Fghn4Gg0CE1jVBONDnFUI6YIarIC62SU5e7mmdMJAOlOs0PNi65po7+HjP30PvlxaeHZ
         lPbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895667; x=1797500467;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
        b=aag4ZTSXCSwbShlSPipRESUwRnn0QO3QL0FxOaSC6lg3MhDHLRrgpLVv59OOdoOwuX
         nQ5gP/rN6h1dKwXHix/5+TlD6KW4xlOl6biHkFg8H1uvBo8j9VigG3mlPsG5yuslQf8P
         EYMj4pfpzzR/5JoPUA96dak1+7JnyvaFnqv2bvwrLuliUmUH14XGJ3meSNELbANw4TaO
         ySpUO3tOw520ajhlN+2SDYMd7vVF4D2hBzYHFzW/WPc3/bSk0Ow3EqwhSw4ccqUxkOqr
         IT1epZXwIU3/9oK6984hw0FhxamN1VIoWZdkkrPSV/fOohnG5vGQLs26YsoWe2mTTnF1
         OVYg==
X-Gm-Message-State: APuU4Z/bvojICpRRPDIjxABra7Gz8B0qywtz8d/uu11FbtfngdlG1yww
	JMwpDbP4sq+rOIsWNSxtqO0FfBmlHwl7HUP6DHkgv7uftOESqK7u0aIDoat2Efmb/1KAnnGAsDB
	fBa4UctABOq6llIR6040ecyrdWtXK1PHIgbofgPVn3woZ+cg0Yaf3ol6yjJKIAFgwSSE/
X-Gm-Gg: AZFdTZfYTAa8fwFkv/ErInnvK0oK9b5vER1qHA+XYgd3iAVIEG4gjnPlznoVVTgvf+N
	Fr4s0xIHy9F2+idpFu3sOoYtIUq4Ei6es6ypucqreNV+6aAGR/wixTV/F1g144xfZRJZXTchOg5
	I/Jh6pKCc8x6AXa4YGieirBsMGtsK0nvqMwIpV0reQJ1shmh9zxKN50VselOe25u0uhtwmdNPii
	xQp0/N8eww1Gz1FJKTEpk/OARk6MIFF+jnT+A4m7dfsHWUDo7+o0kEoCiavgXZu1mXW/w6zimKB
	lD3mUSsVYYYGYRWzY0uacXc09yzoyxvBBFMZQa9mYadekJKMtPbwHvJXtneoiT7+5+dD5ZxEYhP
	1kg3m66267zcXrsy22nrsG6rGuMToLgH1Sy8TuoGtqwbRQ73UGM8u1d2a61XOErk/x6cyvYs=
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr63273651cf.1.1796895667523;
        Thu, 10 Dec 2026 01:41:07 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr63273381cf.1.1796895666886;
        Thu, 10 Dec 2026 01:41:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55979839d2sm173410666b.4.2026.12.10.01.41.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:41:06 -0800 (PST)
Message-ID: <26eec715-823c-48fb-b27c-73c240bca646@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:41:04 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] rtc: qcom: rtc-glink: Add new driver to support
 alarms on Glymur & Hamoa boards
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXyKazjYii87wX
 jg7gGg1JMo5BjKpaDfBek3Z7bimywbQAWFr3Kxumo45ja7A/Es34zCFX2mXtXIiG+la4KB7IaJV
 OHhiMWQ827KLmA1RhK67yZ3HAy0SRUY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXzfp3Aq9N0Tew
 LoW8SYEg2oJNDtJ1TCfGHjsViupd4r/eP9NeVuHXPJjZwODueuglhyGrl7OIuSLtZI0TbE7nuMq
 yVC/CBgX9OZdzPwk6GogFfFwsVRGCEEXxt3fon6LR9cTX1IUaf60gUdGpe37flD6Auo5vX77YxF
 4i1w2BeftXwNvTvpeB2MkGBn+Mss3XgGPfh38KMHqWWF02lMm5F4xdKc8+J9OBjFlyokSA3VWxc
 SzeZJ939s2260rPaZ8nFWq7SDToF8uqZGVjoimNn2YoeFTwlWAsyBh/nD8beVk/SZvYvCKffTF6
 T1Q0fxJU2N63yIYb8rCfohGVQ31OVzWnxXTCh0AcPgeaMhwi/RtHAiUo9cJo7OUdbkTTAatzHnf
 9FIALYusm0RqphbiGSaJJ1gAn3WDgIsrbMwII2bxnNfKi0B/7daH+SWQyxgyGKcyjmStJ9VjIsf
 qIB/nzQ1T3pf3DlQ0MA==
X-Proofpoint-ORIG-GUID: cw4SjN9Utgbobmm_BezTGN4T0WKIMJzz
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a73b4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=yMhMjlubAAAA:8 a=EUspDBNiAAAA:8 a=tOZQrBwpRYuF2ubywHgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: cw4SjN9Utgbobmm_BezTGN4T0WKIMJzz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Glymur & Hamoa, the SPMI based rtc-pm8xxx.c
> driver is unable to receive alarm IRQs. This happens because the SPMI IRQ
> permission for receiving the RTC alarms is routed to remote firmware that
> implements the TAD feature [1].
> 
> TAD feature is a standard feature on Microsoft Windows OS based devices.
> Since Glymur and Hamoa were originally launched on Windows OS, unlike the other
> Qualcomm targets which were launched with Android/Linux OS, rtc-pm8xxx.c can
> not provide alarm support on these targets due to the design change in the
> RTC's SPMI IRQ routing.
> 
> In order to make the RTC alarm IRQ available on the Linux kernel, the PMIC RTC
> Alarm IRQ is also relayed to APPS by the remote firmware via Glink interface.
> 
> To receive the relayed alarms on APPS and also to support normal time
> read/write operations for RTC, add a new auxiliary driver `rtc-qcom-glink.c`
> under the existing `pmic_glink` base driver, which will register an RTC device
> and under the hood will handle the communication with the remote firmware for
> RTC related operations via the pmic_glink interface driver.
> 
> Note - On the Qualcomm targets, pmic_glink driver is currently used for
> communicating with the remote firmware by 3 clients i.e. qcom_battmgr,
> ucsi_glink, altmode_glink aux client drivers. RTC glink will be the 4th aux
> client to this pmic_glink driver.
> 
> [1] See "Control method time and alarm device" in the specification:
> Link: https://learn.microsoft.com/en-us/windows-hardware/drivers/bringup/acpi-defined-devices
> 
> Assisted-by: Claude:claude-sonnet-5

Please drop this tag for the next submission, it's deprecated now

> Signed-off-by: Raj Aryan <raryan@qti.qualcomm.com>

Either authorship is wrong or you're missing a Co-developed-by
(which signifies pair programming)

Konrad
