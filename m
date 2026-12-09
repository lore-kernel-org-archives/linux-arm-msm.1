Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815730;
	b=FwV4RTFhKnAcMbARejrpdaotLwks6zH+LQkR6L/eyfj7H+kEfIgg6vTMN4JownndojqQ
	 CWEFqjXIicREiSJndLreg2n3LflvqmqFacnHcoeL9cmj0/VI4Vgrabsmn6/JTfPwC9Yca
	 7YVMTfXHC+nNTXX4pTWLGoWLklvph+4As1SnUjqYr1NyWg7474QSAbaVv64H1zNOx+78G
	 vLyo2uNcogfRdkn5QmTruv1PjA67Mnf1pyeTaRrtwx4RYLbu208N/p4qCqCsX+IXQumxG
	 pHVildR6nLTTarM4zySr3s1TpVjh13jHtNgJPntn1z4X7B6GK+BahKE8Nv1nYl911CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
	b=Tp1dVX9xI/JEi6PbyzmmxMya4oKF7C18NLeZZ0wa4udzx+cA1yPpSBirp1uddL5x6XZM
	 wz/PIBsQi4EjQWPsrBwVwT2wiYq6kdsL8GufliE8ETmi8iVLfPo+GO/7TaHtMdvtLOTOz
	 1UNiGIBWGSJR0af/71aPyeDI9VPSMhuPBddar+pxAPot4lUETGQfYODVky/5wH3DWvJMb
	 lK8sRR3QvW7V6OfczdAvOSaYARwMP6lx3xv63ePASrj//yJrFCADnoH2o93mK8rRV4yqY
	 slJG0nZ5DKl/DuC8AHx+eL2jT2X5Yp6CAvpLeOzwFPFGkkuGQWI78FLFiaNVI17q2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqpPycLm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abOrIk35;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C06606A6AB
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C06606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqpPycLm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abOrIk35
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASVOi3721481
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:28:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=; b=MqpPycLm6goFl75Q
	623G+2KAbul33jh3xgvPIaSwt4JQ291DCGXCufEIYOZzo7iA5H9fzp64FhwzvrYZ
	8JQKm1639bOl0GtN4LMmsPavkq2C+W7csDHwhpcxwFg02NA6zt5SEr/UQS6gsgKv
	AEAllgM3gEEh9FgVDZhggO6yGTl5kuERygMWewvunLgoyM1ggOLW0ZAUDn2pyQSS
	XmIXbhVeu0sO1l2C6Fw8NDSxXxIhqrIUrWyRSoqS5TiKEOR8vIAKCvANkKXWeyGd
	zJXHk739WsyaAsCf9aykqbpo1oCPeLcCsWP5+93fz0JJeyPnfdNDNMwhN4DE4JsH
	AJv2/w==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf234y1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:28:49 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b37620eb73so1050012b6e.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815728; x=1797420528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=abOrIk3575dKdpRDLRpnj2/sqZ0wGiBOMk2VcHFmKJVY9zHr9Op9A8Yo/fbHqIPd03
         twoHuSBvYMxPWK0ySOWOljIDwQkBklUMLlr/4arlyzikCwTcfAxPBAL0QCD12vGM76h9
         AZuBdNMNSPm9XIW+J/pcRUqikN5avxdhHFKntwVLuFmrYYSCfuFPxMy0CRjW5POStxWO
         bejBmlh9fas7wVLfonXO/bLDWTjlDApBGFK9ytpxXJv9u+m5dkQaDXQ1cmV1I2rNWORy
         Dim9Fpq6LryeThdAjdZIcfb3v2ftlEljywt81FXv3tRd+0axjn0d1xV4Ypf1tOZJdR6j
         LhRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815728; x=1797420528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=C3vXIh3+Bb+peC8Nk8ebyx8Z2mJ8HBANlHt0o1109/0QmdZRsG3vAsolxl0FVhkjm8
         oUmjULdchD8MLjjr42/eua8GRVzLQ1wHuibxDhU5UPi3Es0a4c9kKX54puZ4XcrtOdNi
         2yEkVXcoKTYjTBFJje2VDehmvol+Yw4lVby9Yib0ZPN13qmwUN4FbhUyjHzOGDgEBJdG
         P7PmEuszsUXP/D/oPr8VwW4sQJw+sGuaavcurlKM6rbvpSomQyMXlmV8iUNpiJIQjvfg
         g/B8O8sEQwmmLn/7J7CuZiML/yRmhZ0p48vvzWerGLSh3hwsNVdaIZhRIONYgR8g4b1l
         d1Bg==
X-Forwarded-Encrypted: i=1; AL+hErH9ysZCz8wYYnhOzLnLCBpwe83iX2L3stVSGGUHabWH4mWE+7oUHLYGw2CuDJCLGQjFYWSRUAnTHhUKmnXg@vger.kernel.org
X-Gm-Message-State: APuU4Z+0/aSTwopKxg1AZS8RUzyQI2a4sbOpdIYWYKqPGmpxC7DotR7I
	T4br1RBP8QtmznGyPyCXYzJ4beOtvBupDMbLSGbDvvMemQxIrQTz5K/MeA9c6uLjdZ+HI3toLFP
	UiHZywqpnwLcALrE+OSG9tYQZ1fJCeuEkDzbNe8VbCTWvDoIKGobB6fRPjzloK6kxHj8T
X-Gm-Gg: AZFdTZf6ABbDn3rRcYGG/J12714BLcyFjjTbqXff0A+8nKbEPG59q/HiZhpYwQY0Cq7
	op0uMHWxuE1FvErEfWk/+iglWfS54gJCTVO+5c3rGXHm6yxaawS0C+AoezHR4Fn554nXxXTMyAC
	JDSeCsfiYi6y8ygmiKccRcwqW23O9AVIPvIyyHmqTfB9fRgI7RcsLG9dsK6O70/czS/pK5Nrruh
	ESPrs7xM5QVS/Z5FwVNhQnKWmDuw/Qy4lrvn+C1ln7f6KXBr76zV226vinnIv+vvJaBQGDFAQ4a
	7OimbIfEND297HRkFGw398iOa/8y70hHxQO6Ev9ID/f6Rck8EotnXrgJay01h/wl58thSJl17ST
	IrtMt8A6nnjjqi9DkKm6AV+l7ABIxvjTTtvYWJbW85Ofm1FQd+wkjIK1jqeAMq80OOOzBdv9Vk2
	w+HlVF1mcJL/oO7zyvYvGb
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972652b6e.18.1796815728380;
        Wed, 09 Dec 2026 03:28:48 -0800 (PST)
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972630b6e.18.1796815727936;
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:36 -0800
Subject: [PATCH v3 3/5] arm64: dts: qcom: monaco: Add refgen supply for
 PCIe PHYs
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=1304;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=2q2ypTLym4EqTruYtagojTf2mMgo/PF4IYuvkO5LqgU=;
 b=PRMNbsOE8/CBbvKrsm3w62IQNkANHSqYAS9oDDA2piuBhY0CnWo8NeZhXamWxqxgjSF4OY4vb
 fpD5phB3il/Bw2nhJOAeRrUrtuXKbbG4DuCo5Vc7wc0w3AlCxN5Awbw
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: _aePS3snnSdJtBYBGOYVvBFNuVKa12OG
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193b71 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=rLVSsyQljGi54ROInG0A:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-ORIG-GUID: _aePS3snnSdJtBYBGOYVvBFNuVKa12OG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXyMIKAaO3BSrx
 Hd/oy5bO/TiWjRf0A6esEagJdBeibGgwt6i59WhRJStPRLExw9nA3sNdV8vCGHam85Som6h0AEP
 G/iJcIJr1W8pOjk1tq+/di/3aZiHUCUbQ5ykrbxKTn3wCg8ql9yCPmWCJkU7bcDId6ZidUOgzaZ
 CpxETAcx4kZjauliT1hrtWwLXgysrPk3QmQ80AiIQGzX2s7aIoWZoh8VAxbrYMNIXoWYcGTcdic
 IkmmhLuAvQz8tj/FnEN/xqNszdWNnmvccMvRlAhRSVdY0SHSHmWKIZdJ3RLvrhGXQawsXPeJN/W
 Uf5o+dbiWcAnH25XYOw38HInEvqC1Fw1uxXFsr2yT0ICXHprSONm2TlWYFXdRJfOExlpI7Ws3IM
 ONhuGq6u/dbFEaSqEc/gaOedkbhVM/UZoLrR6YhzLgfJzeJ9AKWO8+JvSKZf1cFjhyayWrDzZ1T
 kdrM01TgW58TQq6mGEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXzB83jVQ+f1Yu
 gKTEjrFo9yeyYBw+GGY01JmXdcAvD2Gi8c0NBVauC5P/nz5RvmjVoeAEsP2wHCQJrjTHSL7eZ/z
 9HObyAi9CQ4VREE2U7V2icfdTJB5CwE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

On Monaco, both QREF and the PCIe PHYs are documented to be supplied by
REFGEN2, but QREF is in fact supplied by REFGEN3. Because of this
hardware issue, REFGEN3 has to be voted for explicitly, otherwise PCIe
PHY init fails.

Describe the refgen supply for both PCIe PHYs so that the PHY driver can
vote for REFGEN3. refgen is an on-chip regulator shared across boards,
so describe it in the SoC DTSI rather than in the board files.

Fixes: 46a7c01e7e9d ("arm64: dts: qcom: qcs8300: enable pcie0")
Fixes: 7565ec017020 ("arm64: dts: qcom: qcs8300: enable pcie1")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 7b5955809866..4b5e31d5a6bf 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2542,6 +2542,8 @@ pcie0_phy: phy@1c04000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 
@@ -2785,6 +2787,8 @@ pcie1_phy: phy@1c14000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 

-- 
2.34.1

