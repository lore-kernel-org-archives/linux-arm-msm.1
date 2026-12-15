Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348488;
	b=J+BmtF6NR2FlCCaI5wdabnrcEyo8BOd5IPEOm4+utriLUlVkVoMQZ70LVBfBjF1JXqQF
	 74U4n59Z4PnR13IRSUAcuAoBGcUc17EF7lqZkRnU85Rcfo1l1fQdGWmOZCYc4ROdyMiFR
	 ram6lbs3qKjVu4E5o66WgxMHr3iQDsKIkSkc/a7Zxjz9+DW9XeibiSIKu13ukAn57z/F2
	 zfwug33OcFc+cO8zuDo7RiP3Oj+Ug63TAgGE/b3z7aNQobkQLPaZrQwc6UVL+PddHWkO3
	 vrhoZfvh2+JMkDXzm+3nkcdM5Sa4qO1DWlelZXSYw7ovJ+IelwmRYt3XxD/pPNFi9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RHhnAdtwLNElF0sAkFLPxIY5QPV0WGS3wD+IVIUK8Cs=;
	b=5KdGB1S0Jfp+SmRBacE4LHHxN3ECqP3GRz9V/4CXVIxktrmJ15c1AzJtexs9Anss+bXg
	 AsD+CudxanIqSIvS/mAMp/z5gwuQ0r/Gv7uh6FmtEdnoxlPHrVBcPOHVrnlwOvGvthLiI
	 uVWZvvgIxPkFY40hNi/sx6pBm6s/pVjYoru1zETySYGREhcUQd0jRZB6j97lII9zCVsd+
	 85dyHuzuqeevcqSCq0yVyG0nEkOOpJQnqcTOtNxHg/f4jj2Gubn8GIQ2PjHlOnDNwkqfz
	 piFXSQ9Iw5eXn4ODW7m2NBA6ARemwk6BsL2kn6VtiabHSkUUA27ff2VmfHYmvM7sWJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jtNHyTQU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VcKUEt0D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8771606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8771606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jtNHyTQU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VcKUEt0D
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pAA469213
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RHhnAdtwLNElF0sAkFLPxIY5QPV0WGS3wD+IVIUK8Cs=; b=jtNHyTQUwiPJdIta
	cpJK5PUsEh6pfOYzPr97J/UfTOV6Ayk7/K1tcQLr3fJ4gT5xOTSDejZbk/xcbyTY
	wfM7rNTrOKKzE1GOu//uJpNGBxACW7X9GFDLvCO+3bSveSARu97OotFQ85KX376+
	0tENSG4ij12byP6fwmyKuRv2sbdzf2VLolALk9WbfgL5GWyy/GGrdhxUQ6UEPVs1
	3i/Jtgm6MW01paU+U50gMF/HkoK5OA3uKd+gFaBKzuIx0yaRZNoTLrwyeK6v1J0N
	pSFOHTfvGG7Ly2LJwK9BITrs0/W4TntEU97Q1WV55tt/IaUHUddwX2DBpW3YMQ+s
	oLwQ+w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt3vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:06 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1729dd122so90769241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348486; x=1797953286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHhnAdtwLNElF0sAkFLPxIY5QPV0WGS3wD+IVIUK8Cs=;
        b=VcKUEt0Dfcx13rvIHgKAfM7OvRg+scz3Mv99Ow0HDPq2edHVngTUuUGxQcabNSZkI2
         RE6Pf5rXubq1/Jk65U32Cj211JI2hGXZ7ZIveUAj6zDoMdyNCWtXuqOH4QIu5X6cTzc5
         jHlaE+d+0wqA0KjfTl+PKjmxvQ4L11tOuTs8mRX+VV7+vmfrxXwUCNU1mVLjXdRe8XJO
         eY5WF7OK4vYpRvK2I93Iux0rmYd0ZDfDvXWF+vwqdCIo48EP7hC0xmv5xCiSpH7vJaly
         6L0nF+GPPhpB3IQGr3xX42KqtCY5sTHFQBjPK6D+p0cGyemAEGiNiUXGWmaekaGO+gWC
         tYSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348486; x=1797953286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHhnAdtwLNElF0sAkFLPxIY5QPV0WGS3wD+IVIUK8Cs=;
        b=VpAa+QvPQcVU6NGNJYVxjhi8xDN7SNFt7k2FtogqxeW42UQleRG2V+hbicIBM7Xvw1
         zbF2mLj3yzZBSeS8ROg0WdQMmmKn3U0lTdYgjdDIrPVkgQjh/0dElauQOdEKgfMIr/as
         rbiUR8KzWl6b4k0P0/bnsij8m05K+oUHtGiGeZaA+Zm84M2/hJv/IUDbNemQpPuHu36k
         AKTNJGqeA+zkniyWHxCy6y4GmI/LxjXkpjyd9lm+9HVv67FhwqFwC9Fl0pYVKZX0S+rP
         FCBJDRBrPcn+xHrzPUhRZyplmPYBDdXlDWu8Vdn7KJeDFEifDiROadIWkGapf/iE+LOf
         wTew==
X-Gm-Message-State: AB4q+uHkT2zqYg8uChcmcMiVMKkDnRGj76VcvcS6CNiOnmmwi+Vppar4
	59zD55oEGzRPXG5mgNfFSjLDGmTZXZiqc0XzAlpIjM8Hl40EdCNKOdAZ5ith7E7HYS+iXGe34qA
	tuw8BRC7ePmAEYXmySxSmoQA+FWyJeaPHpDT00oPlihbWpn4jzUh6WLdLtpR3eetRxhe3
X-Gm-Gg: AZFdTZdsO4PzWNingAaX5OzoASBYo4pFUrlUHL9z/M+MlyBrna3LNiIszZlH2kgqVye
	Deh2EOjT0BfCzwaUfEHu3fDYqDECB7Z09Y7b7pqKYt/ZD3F9xBufJ52d1a912p1PJHFetvrC7Gk
	JB4/nfRsKKwNbrmyq456hcZqf4wfMfiONLc4fROjHxTx/U13+T31w1Y8V+TY/2WVI2FbbkFO2mF
	JUzNqK37KklbnnZgeaTo12W/CQu++jcMcU/3l9CQQLZBulSaYNl15veQA96pqatx/jFsd+kmDXC
	a6QqNla+3oRVQeVQx7UQWLgKGE9rERbrrL3SDw66TCDZWq08CIV7DFrF8jbdC3OsAxGpOQCFHDf
	R78CRB5ijTP3rsL4al0PAawYEk/o6HwTEy/9dfhAn12D2AC1z3DAN3fMcUPEIXt7GYEuGTn8DO1
	1hzK7rZOvIY8u84z3w1N6g43Cp18fbtgaxrSHqooyp8Wy0h1UqIOd6UukUdpHkuXTkdBTrOaLt
X-Received: by 2002:a05:6102:3714:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7dbbf0ed4a8mr918938137.3.1797348485767;
        Tue, 15 Dec 2026 07:28:05 -0800 (PST)
X-Received: by 2002:a05:6102:3714:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7dbbf0ed4a8mr918889137.3.1797348485008;
        Tue, 15 Dec 2026 07:28:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm540778e87.38.2026.12.15.07.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:28:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:27:56 +0200
Subject: [PATCH 1/2] soc: qcom: pmic_glink_altmode: fix SC8180X pin
 assignment decoding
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
Message-Id: <20261215-sc8180-pmic-glink-v1-1-09b35217f99d@oss.qualcomm.com>
References: <20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com>
In-Reply-To: <20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jack Pham <jack.pham@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1509;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fHCLj6mkv/s4alK/BBL0qcm1/uJDeGXoNnuJYvjvySE=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiTOPFXi6Fc4lR65is0x5dyDJNLGljM/jcZRU3sXcZV
 /ef4qBORmMWBkYuBlkxRRafgpapMZuSwz7smFoPM4iVCWQKAxenAEzE4RgHw9I5Gh45M0vlC1bu
 C62dPO1PSvPSZd68W80E1ytLFpm+K5fPjDMq4//V+tckW/y68S3pjZVJO3p4z/LsOvBS2+hiYOS
 N729u3n2689eJDyIOZ1u+zEix/6Lil7Lh7eyCe2n9BQt2Ttb5aWxqOiu7YFbCx7VHWqZPn7SIty
 fW5cPJ73MObtma6OplkrIjynljBfsp39mGQu5d7eGpXEYB+RnRlSdyXzousJtWvXPp7/vxDSJ9q
 U9eqF4KjBQ/ZiU+1epBwsQ+ljmn/u8WUW4vMVfZxRzHl3HAkltgdrf15iydvhXBJznqJMtaNGQS
 bW8brriotjjYoMHFd0LEQvvzokLu2d+1+T15uSUL/QUA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: L37cT4RtrGcbnKcYtd0YHC6Lob6FuXwJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX65HY1xoRVsdw
 604N1xKpOoYWUvgFkzYOrR1F7ahPB/Sl0j1Poe8NfdANweKi4ejpusN+zZz7pd++Y4kFZUO52IN
 VHC4f1qCfnLrS0xBM0KXSWocI7a+f+U=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215c86 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=PIVm517qoGjIHkFMhy8A:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX2HyAjewdf2hG
 Z1zRDuEz/qa4NrEyHy9bIPW+zOYMz20NuvsFD9Nl+wAfWLcnOFbT4VBVKuG0IgTRJx3vuRof5Od
 dnYUMZA75FNSax/BVj9oPwwT19OtIPGUHbQdy7G+X3kwQhUG9p8+FEzwI0Fz3t5FVTuhikQqkhz
 qNM7bHsZHpsSkI3rdyWiNDDzBKdradbnMabd34MrHqpR2yRWZws0MVrdp4nW+0ZMQCn53s6kRv/
 mRyJYhYLERSYL6hSC8hi+1dkxp0DcJyqWLQ7Zc0G8zm7E4OZkT3YEAzt71A5tH7owRluKUiVNBZ
 k4LlaB6JcGjum6KBL0jvtpXlicCf6OqS+HoFFDByfkc10wQNvuqF1CCF8/Bw/dDqlrFXJMUIIUL
 vqBMm8+sSwuIK5gK1W7sDdrvMiq6LSnqcqQTa9lyr9Jz0zaDLHbK+nHht3ltLGmhaXssAs7k/UC
 Nx11oYLFb5vVhF5XKTA==
X-Proofpoint-ORIG-GUID: L37cT4RtrGcbnKcYtd0YHC6Lob6FuXwJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150061

The SC8180X firmware reports the DisplayPort pin assignment using the
same encoding as the newer platforms (0 for no assignment, 1 for pin
assignment A and so on), as can be seen in the UPAN method in the ACPI
tables of SC8180X laptops. The driver uses the value directly, so pin
assignment D is programmed as E and C as D, making the PHY use the wrong
lane configuration.

Subtract DPAM_HPD_A, as is done for the other platforms.

Fixes: 080b4e24852b ("soc: qcom: pmic_glink: Introduce altmode support")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_altmode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmic_glink_altmode.c
index 8f42e6a58677..f4098b986c1a 100644
--- a/drivers/soc/qcom/pmic_glink_altmode.c
+++ b/drivers/soc/qcom/pmic_glink_altmode.c
@@ -440,7 +440,7 @@ static void pmic_glink_altmode_sc8180xp_notify(struct pmic_glink_altmode *altmod
 	port = FIELD_GET(SC8180X_PORT_MASK, notification);
 	orientation = FIELD_GET(SC8180X_ORIENTATION_MASK, notification);
 	mux = FIELD_GET(SC8180X_MUX_MASK, notification);
-	mode = FIELD_GET(SC8180X_MODE_MASK, notification);
+	mode = FIELD_GET(SC8180X_MODE_MASK, notification) - DPAM_HPD_A;
 	hpd_state = FIELD_GET(SC8180X_HPD_STATE_MASK, notification);
 	hpd_irq = FIELD_GET(SC8180X_HPD_IRQ_MASK, notification);
 

-- 
2.47.3

