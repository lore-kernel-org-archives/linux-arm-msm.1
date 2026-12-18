Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603452;
	b=hk3d1ZoRnL8VLepL0F9wFMvZrOR5NffCU4O4bYmUeTTvoFU85Wz9eHqhQw+V4gjVTz2b
	 F0FhJhHQcI10oX0xNZTj+QqrunaM4N9iZchc/XTNhLzKZsIMMz8nmzIGKsExcRwWcndmO
	 r2m5PjCSry0/T3c/TVNB21+vP4wbFJrN6EDCc6ZJlWjUkNrWRG95ou1fwPbXaeVACVYxz
	 lIQFLqjANwlSHliOvETc9YVVxlQm/Q/xhtKGY7yuwvNRKEGXBDTeHDkRFzzdqbJNAZydD
	 x7nfmuj1/vOvn9AfJPJfOCrJnAC95FnHkuuzajolhZGQ5LiEMcyftb9xhff+BCcnBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
	b=MyQ4zgct8t1Ch4V8KnKbktxflreKLW1jow+Wj9mTIvIkdBi4h8V4dKFzEwBFI4gZSMf4
	 Gp+6QBZyxDlnGC73+8/wYVswIQOH8UnkhLRDLSQWF/f2pMh5bNQTMApUKNBK+DVw0tSrz
	 o4mBAVMSqEg3cS0geb3sAjcWU4mqX/itWLALAJ1B+aEExjPcyahJwrpakfaX+zOanL/+c
	 kwGtQnRZCwxMuiBILFomwjw5adiOfudAtL7tOqm41e6JhZvJQsSM9cCTvjEGNWwEGyop1
	 uCV+SMhffsK4Gs/GHCDEw14M5ZWycQTLAIhvNwe+a/ztQvhU/QbCC/rd9dKT3l+CrZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LByDzML4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF8860A3830
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF8860A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LByDzML4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnCg3235499
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zJ20h22hvR0
	Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=; b=W4Ngl9AOsi+eMbo5SXu49ty9Rqk
	xtDLr4Vgljzv+bmH2hpYEc/PzFAAc0Jsk9GLE6G02g2sAdA3hDj9wS0pS+fkV0m+
	ytCpFYzoZGv5pvEIFK/0lYu0WmYDCfL+1Wvwu1Fyou1ANRQMkfLVYQk7hxCEnio7
	maurLJe8SK+9mPdROyf95cp4O6TIDETkenfcE6SHjXr0m6L17rkvUq6x8rTU9o9d
	mmsBJDHboWcK0odDsl/NchhH/SoMAJWHvB/727r8H1yaygHNezdyKHvuS82Zm4vV
	9dkolLUSETq1gUZi/wsR/n/wmJHAAaVmk8a0JWUg1i3+JLNcFNqxNlr7eVw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygyhh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd82dad7c9so75302137.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603451; x=1798208251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=LByDzML4Nk0ysPjdi9RysermrsMvXydSokA0nVa9DZphMna7BJfsUeMWM2SXL8SP6V
         R4VA7UxmiEpLSn3Q98oBxWlZmNLwkJjnBrpewwNK2NT9GCLalNYMKj3TTi41KQYt9AJD
         VYAEdJA5LCl4hePKQvuRHocE4NBf2sQ7J7O3LYPMF4mNtc4woPfFUxv+moh+TuKjdCC/
         LkIO/d0rO3gqT31jKibyFPhS3DKzpvKfFT2VcjaD+k7woHyqEXZDVgkz2OUcK0v1tC/w
         WyQC7EJa3WPFy7j+6Kxf4IaCtcTqKJCkMcVnkM6Hp/5WxCzbWG2Vckw0xd0lV2Q7z2q1
         V+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603451; x=1798208251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=i7Azy3hQYpOW3fd7HbojiHQ6AEOlwrFcmF2s2OsUMbOtw+2ds+eyayAeJpj5Q3eFCH
         UlMnFbiu0UXKd/jo98T7pr/k5w4fl59JRfMT957ZsZayv2jKae49r7r9hxoOk3HCA+z/
         EhR4uMvboWKjzpe59Eb1/sZKnnBhM8kIzHmWJs5XUXhLKJ24behNZw0TyfGvT7eC5qYe
         bEoqaQrI03vaEFU2QDZ25mJg40O/ESM365IurtXmxRouzWDTY/vkA8djriIEUkj6ySPU
         PtMwnbs4BsSFadwMgrlp9LVmw+7YvtwxzNxLmWLqgjtFLbwjuSgPNLw7ZuvjkLDtFq8o
         qkDQ==
X-Forwarded-Encrypted: i=1; AL+hErFRJqVfydnFuzdfhrmdyta/oODCRBNYTP7uiXhzU9s2yncqJExLmlwuQFk5q63QG524TIlzzjGvU8vg8aCB@vger.kernel.org
X-Gm-Message-State: AB4q+uHSuLRAhPGOBlysz/PHJ5GqKcYbLak1055hV5Npzdj9/a4gSgHr
	VIcr9V0im//rf3YOmlPSzJz+k/x3D+k58Rr0dLtLnrosuRuv/TXAKjNvlxLtpWrzg/upTSEHZgo
	DazdTG878uX0MQn1EyKJaGKEuyPxeRf/BAqizqzXqNHuyTHN74CXX0TknbxYNE1g83IGS
X-Gm-Gg: AZFdTZeG24XcrSUA1jZFv3WYDU3jIzdvDkf0neQ0J/GR02F3fr2G4GwwO2jJTVn8nkt
	PP1/by1JDLFGiQw/fAENth7PqKBgMCfkdRjsL8eV2d/9xErUV4PvTDaO7z+71VV9FRorZgTOd0V
	+HfE2rLHqIMrgIHNW0ktvTKfJo2yNxG4sQpLxEjSl78P1hnctb5SFCIBdkYGI8FJCfiNy/UjwYJ
	k4ExzGRddotUCAstje7SbDxY/JB+yhEO0pjHJj6jwFJMMAOspn1hy8JBJYvbcFQ5x04zBh83na7
	wruxf68RZ9nSDlyswFpCNQ6+nNBRU58QCxPIeB2lCc6oskt8E2KMBjhiYAmLw+yF+O1Vs1fb//o
	jnyITENBAfyKWSULwdCOZfOV2FV0/hrKFC+K0+TxrZInMzeRMBbAE3nwxcqn8t51b4iyN/yzust
	d9yycYCc03
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477138137.20.1797603450517;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477097137.20.1797603450025;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:29 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:04 +0200
Message-Id: <20261218141704.3506896-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: DHJA3upqZbaw_QHyZnw-EaOMUFtWk6nA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1BSJl9/dkjXb
 iHauRx1iA2LVL0nW2TxKsjJwxS+dYJfEq0my8V+cCcgvuSY9IXVXtZZqN2U/gnvc/htl9GNokVm
 LHeiBNEAzeUxxcxDc1vpipFqBRmbKo/9pimi7mgzKWYYqyGbTmFZDJR3k71N1yk9C+asClknZfE
 04xOXxeRbTiPFapfNhzmsld2liDlzm8v7BL5EL5wmWAoniaqzezreqz2aYFdw75W9wqMal6dPfD
 Z2HaazJyYdEoDFRJue6Wad/YbzhRkXy9w9LmoGxv4l98YQXNQAoJilVJBueUhhzR5udHTwwgmea
 FoOZw5haREzgKzLf/3prFpg3Jb5S2/JqNMJ9wnxK0loC6SbQ+Urf2UdEEy1rEtrv7AMsXoVOHCo
 O16RD965LKh2PL4qSLnQUNJhemamjw79e7Ao0mMWh2H1zm94LnKOmCEMsAzQ1BFYBMiWnUOi1ko
 S64EB8wiYdtfW5UQCMA==
X-Proofpoint-ORIG-GUID: DHJA3upqZbaw_QHyZnw-EaOMUFtWk6nA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX74DzwS00om83
 3GUaQLxzjJ8/oksXDQNiVYPjbUeYN1Gb0Ux98SlrUD+cwbYDD/B/VUM5XpJJ1SMbmqZFNVd1AVN
 J2QeEXtH3f91qKZqdwOqyaWGuDDrL0Q=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25407b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=_uaRI-vO2fFeZr6nDEYA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..83f0e9c84fa0 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,45 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-camicc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "ahb",
+			      "axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		status = "disabled";
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

