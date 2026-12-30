Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622162;
	b=Wfx4fmPMdW374IT1nYM2iOv5Y+bhTV2zs/qP1uTZBMqycU9Uyq7774IcOLLIFwk0R/N+
	 4/8U69BJRtgc+LqWZNBDlx2IFH8BIn4iLbI1BLNliHdGxBpnGZPwTRjP/2taq6va2Zw1H
	 7JGEYdlKMQVwFFctCKCJF/U5NcjTPwtqBHx1STRtCkjHBaKxN467ayiKZ/aqThGQKS6qN
	 e5Mmf5ndu3dL2QvbXgsgIVbhbfXlt+KCx4flFz0xSHA4jZ5fyLbEUA0s6HhTfDdwp8kkJ
	 AkFQjAFlnzSRbeFr5EqzJsXX8By56mm/32xVumB4kK+OCSp5ZEzVY4W6NiSpaFNbINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
	b=y3puc7/c3pVMUhRDkBzH3pcePDEMcLxJ63ZXKrjTGh0/VVMw10EdTY5Lh5Wub5hYvG0U
	 QibE1+zGm5Pub/F+RFuEq02TBjSNeV127RIv24cW9oJPoqSgzvzItavPZXMH7TsWKpsny
	 SDfwuLsjjxnURNY+ErG/wR6kzSjHgcaqTqK+c4v08OYPQIr8GgLoWiV3mlQhijCknWOHa
	 K6fcjWRX0um3iKC2vHZH5wqS037+rYp8nI/oS2zAMNGLCPOpmDIbTCEdnF1Ie8KK3ZdBr
	 v0Hsiv8C6ymmQHo4M3QRgv+Jt2mcLNwalJYpBkO/Ad0QsgYLEH1h2x13KDNS1llHSTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGsovfFS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8U7YMns;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C61606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C61606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGsovfFS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8U7YMns
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a7gT3440722
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:16:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=; b=lGsovfFS3UBKqbsd
	5glq+VYcgBNl0BTgjt+gX1SSrIZmzxUZVv3v3HoXzaXyVrx2T+htCcJNmwLIGDC9
	SNW983ziNmeI+9u4YMgfQL7Fxi4EAg/BMdjsGalNRE1QMPmr3xbkf3VMjUymfuq4
	CIUpjb5GdHrzHf3WsVMah+EVuR7xYYLSo7udD0lSRo3bTovVkHjWn5oV62YfvNJK
	KhuvR5kezr9My7hW2+cEqWY8QW89lBiKVL4s4qmxnE2qxdvfYzv46Dk4ADwlzJk6
	v9ZUnkxrqaF1+rkgVSKJs4yI5mqchdqk7NEXGz5AzuwG/dwB4d1Rn9C04l/9gLR1
	/2KNFg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp3250v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:16:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso4479395b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622161; x=1799226961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
        b=N8U7YMnsLHviC8mT6VNILCUADoG7yLRTwM88Mc6i7oMTZKVgu1ByD3xnJWjLJXKjqQ
         KtVM1MnFd/fWUYnBdFjMF5fwMRrau6V3j7tbmIF8HQ7PWo0NhM2it93eqq0w/hI7ijlc
         3PCDiam4hLdsaDO1j6FhXtcpfX9Xest8S3TSIaxX/11m4Wmfu6Sxy9ejA0byaXzW/8rN
         ZVmnLDKl/JqNY/SsShb113WvT34CHfaTEo6seVen+WVQbYiN11LRc5pJZfmOqrAPNU03
         t94f0EI3JnBrn/XxL+mOXSzqZ4K7OK8WbAj7XoyfjNSqr87dG5VtfpJ2mHHVzUVeSzmf
         UDWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622161; x=1799226961;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
        b=NkrClBcdUTDaxA/ZL90r2Z3L3NaJFC/8h0pacxAOAHbCdziXPXV4Nx9kBHu7Nzj4Gp
         XaozxbGmbS68Fy6yCuYAxiuF1qRpTrEXz4UypfOlBx5q7sV/QTjNJ5GeyBqWuyhzKnfL
         I7PaBGvgpGu5he05Cez9PqEE1lCiZxGhmX/G2UECFuPiG7OgJbHCaYtV4XDaYTjJZXgW
         4k3ohGJZAQbmrc5XVxpnE8Y8fuFztIPYrg54NOxtjNqLcsfqqWLwMkWyZT/KadgsQB3h
         Tw585kxK3ROanaNzwgcg7rdj/W5BSuANqvtj2B+ENHp9Hj1iD98hJAlQoKi3puZLqDtL
         JY+w==
X-Forwarded-Encrypted: i=1; AL+hErFoEwsipvmFOqT7rjrQQMXbVwPLggvyJN5ULUaj+yfzGo5WTu4pesV2hwVg/X0K1bIQ65OrAqVltxhPjmdl@vger.kernel.org
X-Gm-Message-State: AB4q+uHxw1lwKFCxgCe5VhvH1M2vhz3P7tiCwboSP8rToeiqO8UQh3dc
	kqQrNJPaaAVEkelVHpVyrhKtFU/R9idm2Fet6X368SNxHaCyuD4DMuVgXS3TRMqEKG9QwzZn2gv
	XkC45j9kzES8wIGF24CETgqrIur//zoGv+n2HKUkN4rW09ENGjwGgorD30Z7aOO/lfPHl
X-Gm-Gg: AZFdTZfV+THQ6eaVvkWMzKOdZPjJyEI2A+ciUrca4ruOJmtYdrA9LDf0CMNCOzDFiIP
	+DFT5Yny4+BlE69vGyFjbT19/Tia1FhE2vYi627pxR1IVKNiJSEqNCQQDzdRsng67tWJxN4oQWl
	xLh9od55kmKZcpRRPuDTw0tRD+vj3djlrkLRNSmkHq30gcVSdaP4UxVWU+YlB1PS2Rbt4tS5klr
	IqehbpyKYmcLpgZZecMmXoRLr67lZ/fyBBwU96JBCi8hTHJkbK9ZB8rFB3adsA91Y2VS1WN7Hef
	ZSLQ8vJj8HHRmSgUnWkYe8ygkBnsh7dM6DFeXO24A3Dvyv2ha7jC2vcb6Bx0ldIhKS9OlcAxPQv
	Gzy8YpXMkmNagFSC9fUumdRwq3xJzIxyRbGkyUkohPx3PamtEhJptJSYR+pFbVgoVSlRb/J/w/s
	vNEUYb1RFNrjiIvb8=
X-Received: by 2002:a05:6a00:929d:b0:8f2:2b71:6da6 with SMTP id d2e1a72fcca58-8f274d70715mr18283515b3a.27.1798622160972;
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
X-Received: by 2002:a05:6a00:929d:b0:8f2:2b71:6da6 with SMTP id d2e1a72fcca58-8f274d70715mr18283502b3a.27.1798622160485;
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm23845424b3a.3.2026.12.30.01.15.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
Message-ID: <4aadf693-8a70-44f3-b370-e2872eb5705c@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:55 +0530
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
Subject: Re: [PATCH v7 5/6] usb: dwc3: qcom: Support firmware-managed resource
 states for power management
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-6-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290509@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290509@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX5i9FHVcso1B4
 DNWQTRdv3ltMgXbxOeY3NIRpzqP4OdFdrumTWuHpmqx1wOAtlsqp5TSKSKMTFf1h5am06shqZvC
 nmEwLdBJgVEeTB+iBEGwQf2wJyU+f06P1UHUPeNSdxwqkwuHphcFPbWzccRqNnLbdln3+TxBvIg
 Bamq3auQPSm45FcL584ZknVameZVyThm4qYalZKNZ4J22LLGbIdwEbXDorPhkiOQDaU9QEq9iyd
 rcpqhjurzjPy5keN0X7M/JT1nbME5X3kfrbEKfDkUzb5ZxmTCTDb5Wv/nBMfpbcXrdsYNi+ujma
 /n4bI++Nzr/RSMq7+mEGyObax8pV8t3ToC129z4aXDVfu9Hqbupx/mFqWw7hG/NDATpndx2otZk
 /9bM8nPcnqnACoJYx+akJZtovKG9crhd6TfKAeOMwfRQa1TcFGww0xxYCVeNeJo0KjjnUYYmn01
 sWJNCnyhYe9Wxwpf8Qg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX3yqPjGAq2sSz
 jmAEnVWGFjxeVfHrCvzwdAUipervyANrd1VgWGsiPo7TV8gDYnWDhT1feF3jxZEzX5j5fF80+FH
 +orfKHLuxaIQyTmfj4g1TAYDaIe+fks=
X-Proofpoint-ORIG-GUID: dl8CIFwbZg72ma4lPGz7EEb0YEWBLK_d
X-Proofpoint-GUID: dl8CIFwbZg72ma4lPGz7EEb0YEWBLK_d
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34cbd1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=21kyl6Tx6I3r1r0pf7oA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

On 28-12-2026 07:37 pm, sashiko-bot@kernel.org wrote:

>> +	}
> 
> [Severity: High]
> Does system resume lose the QSCRATCH_GENERAL_CFG UTMI-as-PIPE clock
> configuration after the controller reset?
> 
> sa8255p_dwc3_qcom_priv_data sets power_lost_in_suspend, and
> Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml requires
> qcom,select-utmi-as-pipe-clk on high-speed-only SA8255P controllers
> without a USB3 PHY.  dwc3_qcom_probe() only reads that property into a
> local variable and calls dwc3_qcom_select_utmi_clk() once at probe.
> 
> After power loss and dwc3_qcom_reset(), Qscratch returns to power-on
> defaults, and dwc3_qcom_resume() restores VBUS override but not
> QSCRATCH_GENERAL_CFG.  Without PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW
> restored, dwc3_pm_resume() -> dwc3_core_init() -> dwc3_core_soft_reset()
> can fail or hang when no PIPE3 clock is present.
> 
> The !held recovery reset in dwc3_qcom_remove() has the same omission
> before calling dwc3_core_remove().  Saving ignore_pipe_clk in struct
> dwc3_qcom and re-running dwc3_qcom_select_utmi_clk() after
> dwc3_qcom_reset() would avoid this.
> 
> [ ... ]
> 

Same as the reply to patch 3 [1]. The reset in the !held recovery path 
in remove() is covered by the same dependency.

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

>> +			}
> 
> [Severity: Medium]
> Can this early return leave dangling registrations pointing to freed
> qcom->dwc memory?
> 
> Platform .remove returns void and cannot abort unbind, so
> device_unbind_cleanup() -> devres_release_all() still frees the
> devm-allocated struct dwc3_qcom right after dwc3_qcom_remove() returns.
> 
> Skipping dwc3_core_remove() leaves non-devm objects registered by
> dwc3_core_probe() (such as dwc->role_sw and power_supply/extcon
> notifiers) referencing freed memory, causing a use-after-free on later
> sysfs reads or notifier callbacks.
> 

Pre-existing for the non-firmware path (early return when the runtime 
resume fails). The firmware-managed path only adds the reset-failure 
return, where the controller cannot be accessed. Not changed here.

>>   	dwc3_core_remove(&qcom->dwc);
> 
> [Severity: Medium]
> Does the !held fallback enter dwc3_core_remove() while host wakeup IRQs
> are still armed?
> 
> If pm_runtime_resume_and_get() fails before dwc3_qcom_runtime_resume()
> runs, the wakeup IRQs armed by dwc3_qcom_runtime_suspend() remain
> enabled, and the fallback neither disables nor synchronizes them before
> unregistering xHCI:
> 
> CPU0                              CPU1
> dwc3_qcom_remove()
>    dwc3_core_remove()
>      dwc3_host_exit()
>        platform_device_unregister(dwc->xhci)
>                                    qcom_dwc3_resume_irq()
>                                      if (dwc3_qcom_is_host(qcom))
>                                        pm_runtime_resume(&dwc->xhci->dev)
>                                          <-- use-after-free
>        dwc->xhci = NULL
> 
> Because dwc3_qcom_remove() is also wired to .shutdown, where devres
> cleanup does not run, armed wakeup IRQs are also left enabled after
> shutdown powers off the controller.
> 
> [ ... ]
> 

Wakeup is not enabled on the firmware-managed setup, so the wake IRQ 
thread does not run there. The IRQs armed by runtime suspend are not 
touched by this fallback, and the .shutdown wiring to dwc3_qcom_remove() 
predates this series. Making remove() and shutdown disarm and 
synchronize the wake IRQs belongs with the patch that enables wakeup.

>>   }
> 
> [Severity: Medium]
> Does this early return leave qcom->dev in RPM_ACTIVE after a failed
> system resume, bypassing the recovery path in dwc3_qcom_remove()?
> 
> On qcom,sa8255p-dwc3, dwc3_qcom_prepare() runtime-resumes dev before
> system suspend because power_lost_in_suspend is set, so qcom->dev enters
> suspend as RPM_ACTIVE.  If dwc3_qcom_resume() fails in
> dwc3_qcom_domains_get() or dwc3_qcom_reset(), returning here skips
> dwc3_pm_resume() without calling pm_runtime_set_suspended(dev), leaving
> qcom->dev RPM_ACTIVE while both domains are off and state_lost is true.
> 
> When dwc3_qcom_remove() later runs, pm_runtime_resume_and_get(qcom->dev)
> sees RPM_ACTIVE and returns 0 (held = true), bypassing the !held
> recovery block and calling dwc3_core_remove() with the controller
> powered off and unreset.  Synchronizing runtime status to RPM_SUSPENDED
> on resume failure, as dwc3_pm_resume() does, would avoid this.
> 

Known limitation, as in the reply to patch 3: a failed glue resume is 
unrecoverable, as in mainline, and the cover letter lists it.

Faisal
