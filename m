Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962559;
	b=ixQQvNdGk9jrft3Kar9sQGdH6r8LCrZoShZ3hpazW5BqKRuVx2pgW6Qo8ijZ7/L7E/MD
	 xKo1o3S2TQU8UOUntOxDQBly3wXbXRu8wFEH+/PD60/AIfJDNYdDWK6TqtfLM03BxhDws
	 YnKlSjm9H1mzqefrTGC6VSsX4CwcsKLKLS8dhyjF5AL22H+ux9cKkEyosxkkyuWram4/K
	 ViouWGMigCwOfDQxcmQvMbMEpm4mA91j1j64tcRM/U6HwrjE7zjMUfUlThRn0mLuuEGBM
	 atIwDB8sKljYFLNWHqDyOEUQu3lFUDXD5pF5iAXH1xj9436iS1au6MTgVvCAJ7/VUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
	b=NUYBNFTWaNsMCvjBaw8H2diaP21i2zXwXzajiifF3y5oKXvHCrWwZgdHPuurVIaahNfJ
	 t5Dz17fKZw04gWxxiUnBUuetnXFTKVImI0gNlYIb6SOUBjtQ3hhocj8h6zPFr8LOvq44M
	 hQN+Jmk5qtSxJDI1Q4hyAIRhfyADxEfpJshhI5vMf/I6EAOKenTbanWS04wh3vsa6dK7U
	 1JTCwzlT5labfMgjVeB3L+YPVLN7ePf5irmg38Y2JH17NNpoPrPlPlv2VgIk/E1hDHdlA
	 nHi60UXHM4elbJAy7X4Sp4OVTB7B0xLF2FJj4nOFB/oGUsyjEiChPfE+H1a+KqPl8fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UiPLYmQO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEeFwugT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C547B606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 18:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C547B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UiPLYmQO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEeFwugT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4q9s3246807
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 18:02:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NbtVPWxgnTrPHLUT7t8t+E
	fSKTw50N96CZk1oBAN+ug=; b=UiPLYmQOfG276drpGBoDzPCCq39CHBPvFvJL/y
	QYR5yrEzB/VUfd1IZp9f8VF6S8YLamVkeG+G26G6456gfCL73M6WY7uf3miIysG9
	IzdvYujlmBZu0KZErbMAz0htnSbelNO30XdTk0bSD2EaZT2UtKI8i/83sMe/1/22
	kCFXPgIX1VwOKoNISJ3aZbBkqsEFOjW4QVB/dvYdbuA+Bln0WXe5C8qazCzQFCQu
	dte89VMG8Xdo9jAzhuDHtGffCtW3pVXO/B+JwvswsX8KuUDWGzMhcETvtfbi++cf
	HrbTpDbqpo4kMUYBxurzZvIAt+d3rHrNhMQFRn2vZqFajItw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc41rj5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 18:02:37 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7d9ca16f8so15488997b3.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797962556; x=1798567356; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
        b=BEeFwugTIIrD+6FhGzJ0XFLWPtmgv/4Lt+eLISoFuPbOKcv4fUilJWHq577a94gyze
         DQ7i+ZclGRDKhM4+G4mNuqCyXo6YWa2o3YKOtf8uO5+so9ytCZJaeegUbVsh6+5N9Vxc
         x5mQVAjQYN5S62mSdYHpAI/ULaMFiVZtEGBmfMZ2oXZTIQTJQOpid1sXKWvsfmlRYd9W
         P+dP4jU301pSLqb2LyP8StaEAcnhf89zmKJUJtLmGjbHWrgI60TZDzc/svV/wHoUt1ND
         F8TSknDaWCMw7CjPdH2KDXkKB3HoA93XpBneUN2wOJa/3Itg9YP3TWYssvB44m1seV8w
         TrPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962556; x=1798567356;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
        b=hUzoU7XyC36DqCmuYC9iiaYtM3hChVKOiJz7YBthFOoLw1/htcTQFQ4zG4p3tvS3LK
         4Q060OjmcuL06tSaC8ToO6TQT3xRhN2RTvjE115NYoyca/+YmYTuE5uOJ7gSgu2XFt2x
         DQMfYSm+p4fiauGCnCQRMes9AtO6cJc0w2RIloH85077C4MWPxMFwh9bYWRIua29Shw/
         T1GwoeXLY1FDjleBn6uOyRpgezYjI+xM1IT70YX+YSpIOl//P5gbx16FffdwI1mkrArM
         xxKKTaRnaJpKT+mGOxf10ZFZNq/ydJs1XMF0MS/4WSEUu+4pcL+XBS3A6TbaSv8n4HnC
         EKaw==
X-Forwarded-Encrypted: i=1; AL+hErFtogqEBIxu1pIf7P8rRRAMMmqyeKoZkjJcSHpouA+63KEIgXPQU7p0Jy4I7he2I3MkUVTev6AvkVkzFBVe@vger.kernel.org
X-Gm-Message-State: AB4q+uFMFtIchUsBXOnQp1icMCB1AV3t6nJjmgIo5rl9rtwbTGb3F0Bo
	21TWjYW1A+juoH3n6dIAUgfPAZiPQ5hl87D+ZK8OA+gWRwT15GZ7RR3iF/x0aNVctsA3zt08qdR
	VIpkO2bmu+4hixOff3Nu0AhLO8sG3ewQx4eoNZt8D2G0NCgu/Xix+MZleOU5Hm8Ot4HJt
X-Gm-Gg: AZFdTZfGGXSoOZvrVMTiZ2VksbGikYy2GmbS6sJR05oj49KYr9tN49y7XqZrUw1ZCXJ
	YJvZZ6wH9AqL8yOFsHHuSrKEfUW3Mn4f0w8aMUSPnGuAJAMDaGRLSePbuxpTHA+yOhubmnZfAeZ
	mk9uIB7YI0aqDqCNztb33iJVVlijEGbxuCotQeRT/Zok7Sc9rDLYBTOeUMRVA7zySfI7liIX0uI
	Fol8tyXn5fBfW8NaFDjLnZ/hw+dghM/aRffwR+ZkOiRLVo2UDCXgfYq4s8Lb5oIAdqibrJSKePU
	Lx6sQ0PbIYnKUckv60bogzLjjvX4TkmmJYoGsgDJu171exi5l5nyEM21bcAJ7RUtiJ05QXNc+ti
	lfL39wRD/c2VPVQoKlNJNDS8+ajGs0qox43bC+CfqOMs4jzjqCxJ4zCWgzuy51IiH4AvaUKZvo3
	6psUzl7kUX+Djbk8Vpcl6VtpjBH0TX05KK438wDxW6jPHIyPz87IzjLiI=
X-Received: by 2002:a05:690c:a20c:10b0:8b5:ef1a:93b9 with SMTP id 00721157ae682-8b9191e96b7mr8694577b3.18.1797962555793;
        Tue, 22 Dec 2026 10:02:35 -0800 (PST)
X-Received: by 2002:a05:690c:a20c:10b0:8b5:ef1a:93b9 with SMTP id 00721157ae682-8b9191e96b7mr8694227b3.18.1797962554926;
        Tue, 22 Dec 2026 10:02:34 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm50186657b3.38.2026.12.22.10.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:02:34 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 13:02:33 -0500
Subject: [PATCH] arm64: dts: qcom: eliza: fix apps SMMU interrupts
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
Message-Id: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADi7KmsC/1XMwQ6CMAzG8VchPdu4DSTRVzEeulGlRqasYgyEd
 3fTk8df0++/gHISVjhUCyR+ico9ZthNBaGneGGULhucca11ziHfZCbUYZhQ0oi26VpT700TaAd
 59Eh8lvc3eDz9rJO/cniWSvnwpIw+UQx9ORVu/6Owrh8RExxbmAAAAA==
X-Change-ID: 20261222-eliza-smmu-irq-14d603904ca5
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: YajOv7ZCL26lPdHXzAk1DO_nouORaMtZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX8BuGLWNhqP8r
 D0sUNLv3HReiLrT+w4iz+n6nw9f+PyJ69Zt9iG8jIv6ZLFFlCyqI/d1kFlOgLx5hCNwuuLBcpbf
 BF1C7bxfCk0les8S8ynxN+IQGViCn7Q3PZuYbrejKGGXwZvpBIDixUqV0VkNMFOahhh7k/qnGKc
 gMsnuH8p0mWqU2CIypq4eLLi+XCsIPNq3JezwpfV12+kI3QjRrt38e/0bY7dIsH55qQMz8DYCSz
 8epWu2ZYq4yRRR1WWe3rjqbjQiYOwcutTPd0EgOW3fDIVlH2R4F9ZAC3no7w8rbzK54z4oqVcf3
 qPg2W32dc6335mdkChlEPB66MY+PazouYfvWS36/UlV5CciLl9S3TitgUvfauIPOjGHP9RhCKSP
 e7P8axbNCtWOWY8O6KAyBdgxRD2pEXeMFkcNUFFVjXcXrx1Ak52h9JYBrbcK7dgXnAxQul/nKTd
 FI+GooD4UQcPWgYm6/Q==
X-Proofpoint-ORIG-GUID: YajOv7ZCL26lPdHXzAk1DO_nouORaMtZ
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2abb3d cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6jbKIeu7AAAA:8 a=EUspDBNiAAAA:8 a=BvXGIa1VeCpza1IC4oMA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX9amR/zepUt8P
 GrE4aoHSsXLDGn6jiby8njo7uCQkHIV0NraWESjjRktCT0ENHCswBIfm06fGiKLPGKXRi3yZVsk
 Xfr4lnwTte1ViZd73oc5JYOM94NGurA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055

Context banks 84 and 88 to 95 list the interrupt one above the one they
raise, so a fault in any of them is never reported. Linux hands out the
banks from the bottom and rarely gets that far, which hid it.

Use the right ones, the same as on SM8550 and SM8650.

Fixes: af20af39fc09 ("arm64: dts: qcom: Introduce Eliza Soc base dtsi")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Tested on the Eliza EVK, next-20261221, by raising a fault on each idle
context bank:

Before, 95 right and 9 wrong:
https://lava.infra.foundries.io/scheduler/job/740245#L3626
After, 104 right:
https://lava.infra.foundries.io/scheduler/job/740245#L5633

This patch was prepared with help from an AI coding assistant (Claude).
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 9d0eacadee3fe..30a98de94b360 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4254,10 +4254,11 @@
 				     <GIC_SPI 419 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 412 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 421 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 423 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 424 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 425 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 689 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 690 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 691 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 692 IRQ_TYPE_LEVEL_HIGH>,
@@ -4265,7 +4266,6 @@
 				     <GIC_SPI 694 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 695 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 696 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 697 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 410 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 488 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 489 IRQ_TYPE_LEVEL_HIGH>,

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-eliza-smmu-irq-14d603904ca5

Best regards,
--  
Tyler Baker <tyler.baker@oss.qualcomm.com>

