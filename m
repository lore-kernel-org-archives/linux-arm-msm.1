Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828004;
	b=iNgP4SKGV8v3fCillvYORw85y/qcJ2Pr0LiNg3lkzHW4Jo7UZbuNZXuaO2o3V3DuuT7d
	 pvRWTg5QCTwmjIetbeA1EDNarYylUotG2aBCAHUBlM79LCuAfvrVgYpa1K/b+mCnY7eQx
	 yUWlo5JI28Pud5vEIvd5ia33S7h5kzKi/0p+YrFnqTzG2XJlLKjBpusVHxx6D5pr/p0ft
	 86aVzzVCVMkAUd99z1BMiHAKCEThsRlrNPAp5bXEwUKusU4NUEkoiNll0mjZQ3Y6X48Bw
	 A1QKHoy2L9+8uj1VxyHrUYZrMz7wk49QTQgJ2OmiFbCYFThINio6niKn8kHbfrfl3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
	b=IDr2op/zGxVatvhLkvmpRHie4/2vV/ZKX5OFGgzU1gJr9iUiXVjRZaA7F/qWECCDDLPh
	 ghbLJAw2MQsSAOE2ElVTrLF5CE7N6Kn09omspdxQt9/gOCRv8zO1iDZVUaw8sppWtTYc0
	 X14O/7zefL1kUCy4/tm+WrknFd89g2aXB7vbroVLOkx3l7Et+nscM/U1xrTWr/NMemQXx
	 2OaHNXzxmGXtxlQ99w/EXsqRbDkKzk830A6uQkUhS+dn9YwiOiMFwH8YuESXACYGNvX1K
	 5ZllMsau4To84fS6jxRMNCSCkfo2McyMqxU3C9OxOe6wJt3VENAtpFtTtgrgYj1QYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PMJAQGG/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ9CBaci;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B5060A6F73
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B5060A6F73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PMJAQGG/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ9CBaci
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee92x1658948
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=; b=PMJAQGG/038glHzL
	vofFVabVDnVrBP/xZgeGI0avpkzEq/sn2dWaaYpdON0LbuE5uryGFM/KofT6jIiR
	809DHcY9/eTjhJnWwJyCso7LSKSX5uncp8m7y2/PkFal6yOCP9D+u/xfjD6hy/fc
	Gsux5QWpDVao7UHe9dq0wuOQ2I06l+bLGPF0H5Yuhyzdj7ZjjC9VNcEWZ/2CNYTl
	wjgBUZLwUtZm++ydZOA+Uy2tHl0X+J42fnHMQsZ6RFji9MB1rxAmrTjnWFegxpH/
	L9Ie9R00YK7WtHc+sXXxCQWws0BKccMHmQKF2uFexnJrsfGxdYuO1W+TRp+G7QKU
	fbnVow==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv81xy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:53:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso16236771cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828001; x=1797432801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
        b=QJ9CBacignHXQ1uR1eZyRgn7qlmeelUU+iwDycaA/mkc8f0aDCI69jCyjV1f+VIOyW
         q7oFBHSNQZX8xyz18hfXunuMHVd/o1dncsGmTPb3AvkyPNTzbxH7xNaiBMQKDcWeNOOh
         sxtNEsToHWdDoDLXQvRvw3FGjGShdWvnKk1XqHkLihS/FZMP7hDKGyPOPEVSRPoIyQLy
         WXcuwul8XtN0wJ4yv+3xpGhYwCkM+wpxqqt4TDf7BbysoeObHaL+xu75QiY4AaTO+PAU
         Sd7OiL6axyprmyLO7ikpDWE9n5GwSZXeuG269WKBtPilNw+oXnpG+zqK5LhZAXhJAVhH
         628Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828001; x=1797432801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3EXDgg96K7xHQVC/WAF9tccMuWl5p5TC0Ik9ADWbPA0=;
        b=SsPoGa9981MDuquwW0kcOOymxr6EI+CWsihCGHMprCnbKOc66LOA0OKUD0NOPUw8h5
         /KUfy0HTyd/bl2ae0OUiKt74D/F/2/RTvxuwHYr2QH/YziPW+OSMMx25MbADxH5zyh9G
         FWNKvzuUN0zUjvD0b/00PQjSzNE1xLDRh8cSKC7G1VA83veVv/JD5TyeYlpK+kvjwBeG
         DRJ3y9HCpGmHqtMYO4GCf3JcZ/mAcT8wuFljbw5Ee/JMk75E3NUtZVpGNmgImLKRoAzf
         xwMLihlVYLShZMGhN+9j6erf9PdbaahGD52/+H/iRDQd+sEj5qRAFEQJqsYUNXAB90Oa
         Qn+g==
X-Forwarded-Encrypted: i=1; AL+hErH9iL2pu39dK4LLD4kO3GGWxj04ueNxP4YNGCdy2Z/I3Gmcd27+/elbKkro4FwH31cfqZOphOM2mm+hxxWF@vger.kernel.org
X-Gm-Message-State: APuU4Z9iCccAnt+5VFNGZYrgo6i3a/3+mxDOIn78xAHvqkvS+AjVVHNm
	oJ9/e0Gl6wvK1+hRlcvvKoy0uXObqX7bXxVCHEwxjVJJebkOnvuRWTWxRqOYL70Rax7SY440jSq
	a/3/PYuPr3KU/HI5QQkPs6Pcojm0HPZdXXpMCM0FGH5rqEvTrqxT0xyA6l9GsN1w6o+7Z
X-Gm-Gg: AZFdTZdAznD/KC/aHBPkVTuNsNk4BhyaHNLV5ckmrC5MQcT41p0uYOABaCYDwJMwOKn
	wVQ22/Hb3LOypXbe/Xt820fprUFHHIqVLHfBcpm4dz3vr+902DQU+PZK9idU7P0sAELC0r81Ukn
	iprpAltYt3qg8jyLCphwiRVFD3Wr++9BH8dvZxPAdnn++yWSop+w9wv3lbHbk3cyB/u473Kfy7B
	kAke2bD2ZB8lsBm72S3uWr0HCMS6S8T6D2AEm3dKOTKpNnC/kSJ0sUND1c1dVq0pDRcIy3MBnYj
	NgRZZ5vuF/kuoz4nKl+g246HAgbAGP75lRyF4xx4xSBoBQLU7BKLw4/+J2ppL+4WZFTQ1rsrkcA
	x4mCPcNYFFgmziFXakCsf8S6bO6Se6woIvaQtwdktpUKrTw9x8RIRRPOGrZ9oI8tXhpqk3FM3Mk
	2mP/Z+R31pzfdjYQrybegM/67uG0AzAGQUCqGOfZNL2eaRVSzk0377hj1rTBgEqvhH94sXF6drb
	jng2DyXZN63oEsvpjZnNAtXTqQj
X-Received: by 2002:a05:622a:2510:b0:55c:ee88:4c78 with SMTP id d75a77b69052e-55e6772b954mr90734561cf.0.1796828001293;
        Wed, 09 Dec 2026 06:53:21 -0800 (PST)
X-Received: by 2002:a05:622a:2510:b0:55c:ee88:4c78 with SMTP id d75a77b69052e-55e6772b954mr90733961cf.0.1796828000675;
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:15 +0100
Subject: [PATCH v8 1/8] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-cci-imp-v8-1-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXypya3tFs2zLz
 i1EaySI2Ds7mMOLNWoL/i91LqIOrl9Q2otg8S8eRBFigH0QQ7/HRCS3mBz7t5zw6vSlwHArK1ig
 pnR6J5XDfF8EW62gEpBZ+0qZYLt2BgU=
X-Proofpoint-ORIG-GUID: chBhALDHmb2lfNNI9Me3XVuTSylbUVuu
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196b62 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: chBhALDHmb2lfNNI9Me3XVuTSylbUVuu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXzqTk2bLWP4M8
 Ca4So4TuU13nyRowixlmX/rIW3K0aUhSDEpfmX6UlQ+j00fa9YAowOxCR5NRBvOz6DhPaCR4rVb
 oKcERr8cXbnw5Qz+Y87y3WdqhLYOKOsXWYyTsUG6NKpVUgQmk+rWcUuYivJ2fU5SaBPDlkCA/q7
 eKGM/+PrWzzheOggug4m/uWnQsAKa70B0e1W13/4s++uzhAcnYfoKuBT0jQupXy1sIt2Karg4bA
 68CVhXswpIV2ctyKtzyGOVfRRHa85/SLeEELZT18rP/cusl/QCAEarbwO8bLtJb5pCJTM5Ruxsv
 MUremiDLR+h0HF8J2fXrsDI/n5LiLi4dfAUymRtzGy9/pdhkF98X73QXYtf60hd1E6htvJP20mb
 4Mx1+oc5V24Y7IVylKcOHSQ0LL/cFvDHGMwqMCCa0Txmr2WIR8GbQUgoVlJtEeEj4aKQ2PKv+rB
 6mLuSbFgk2RUcq0Ubyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

Once devm_request_irq() has succeeded, cci_isr() can run until devres
releases the interrupt, which only happens after cci_probe() has
returned. The error unwind disables the CCI clocks before that, so an
interrupt landing in that window makes the handler access unclocked
registers.

Release the interrupt in the unwind, before the clocks are disabled.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..5d12624f0aa279280422d3104299a483cef64ce8 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -779,12 +779,12 @@ static int cci_probe(struct platform_device *pdev)
 
 	ret = cci_reset(cci);
 	if (ret < 0)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_set_autosuspend_delay(dev, MSEC_PER_SEC);
 	ret = devm_pm_runtime_set_active_enabled(dev);
 	if (ret)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_use_autosuspend(dev);
 
@@ -805,6 +805,9 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+free_irq:
+	/* Keep the handler off the hardware once the clocks are gone */
+	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

