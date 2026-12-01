Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083229;
	b=DRfOJIO439aRfIltN7UpmPeWG2WsQwSLmEnbJus9xZHJiADaiXu49mBhuyzynq7I3ZFu
	 ewHh517zTFE+JvtEqW1Ax9VxKEW6k/Cs7yJUh6bKvihglondyy+72SRy2Pu1qM9ArlzmE
	 ysypXN2eQPfigtXodYcgjmvvMU4GB/qPkKBG+wn3U41kVNJmYc6vw2q6bf6uzE7Q7Hbp/
	 ZMJ4cUcm82hH/RdbXeQ2O5aDsRE0HuKEUAT9VvBByaNzGoCsHdNRk8P0Iwc5C7UKyj03b
	 nMsjkxFzYONwr8+0hUNU3dXzrywh4jQQpQmR6a1I9wUNYiZhPy9AyZi33Fh9pPVMDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=3s5SL29FFJpm/fkV7j5oOPNrez0dGtecMHM5skUUoszQC7S4jcIxyI9AC2HPOMoBwxHt
	 TZCA8JxD1SSmSiMnSHuLtn4jmdV3LuMXcdTgteNCIFHynVz/ImfOha46EBgrsmQWGyDvD
	 5CZIizB+PMcYY4Zl7Wi/2GlZCKs4jSunAoPG860ZrT1s+kvXWM7/gaYtinXpyCAlTIfIO
	 RtrkjipJxuIth7a4bbeU3ZTMT9qR6zPHeWfZzzgfj1reD4ZTN250L7NSI3UgtyQakYxii
	 witfTZFinE5Tlgdx+5eT4S4ivH2uC9o+Aoglfr9Z6bOWfqQ4mazMTtHdlQgZTpmufMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zga0Fbv+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADA7606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 00:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADA7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zga0Fbv+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQF943327116
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 00:00:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=jZZyTY4v/CemZu+8
	dzsjhd1iIHTWVplAsHtiBhN8liFgjbk/ugDlaGZ+BzLfoUiPvl5ZBhZOslCzp21D
	TL+tjKAvCnw3pP3rnT8Mgf1RDP0T1hcX6hYBYEdLfIjZrSzKORMZwWx9PepGckLo
	QF07b7HvpVbmnDdwBzLwhj4gZL3Wk+oDyUtpFAqs5nYPRHvhQfSCLh6rh359k3Er
	ob6DtysyEGFgbEH9m0fnLdzFPINHMganmaGdOcEakGZvSbAFc9rJAcVj7GCdWP0i
	e7smpuJ5BGVPDkc9HgbElebHqRg/ujmlnzwnI5hHTXRMi5m7z4BcOYdQTOjKRfMD
	lT0ofQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793k64p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 00:00:27 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c1cdccaaso775502eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083227; x=1796688027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=Zga0Fbv+WKpyStZo/RUnhaPwO9ryZFDEKrfv0cKjER35OwMFcmjgFYL0lmZlVkR5Sz
         LGFBv+A7QIyZgEx+t87RUn+7V3h1CloyXLOH+VcjIjaytlCoP0W6yZesiTx/eazSskJ/
         qv3wz8uyLFdVlHcwB4z1wR85uIw4djZgqGR9VHSCVxeQQIL/UbALwW4vVU/Dm027md6i
         oWG9hu1hPvx80xjPYIRtcz1gl/M5KXkzP5OqRU92Zgw+PCPeNXSjh3wpOoHlveBIgsVL
         WSIUdjfpIKRSnlQQaAQ0XdLLvc1l4QcGQSJDrBNYqaMi7kLuoYIrDqjP+k7nsuT64T37
         fv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083227; x=1796688027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=yhBjeSyFlcSMGbbcv6UEjmYF0tLold7+Hmahj4vIu0Ec2KmGnq8E83e86ukpbff48A
         0VkyA5MEpKcqqxfWVcpVudHUEgtguUX4HRGBTynLF9ryIMSoV/EdEx15meoZXCXPkqWE
         9yecgS6XQ592mNBfvJxvGvTJw4/qBq+5R4VQvx9qMW6k5Z2bemlLWEc79izWQZtdAkDk
         TVFqLyyB7Jic3gE3+Xd4HQ61DbdXUTu/w7yhdoIxqM+qsc9KNAZi/PLoR7/ipHI+L4ln
         MajwyZUSIqGi28rijR8jd4JnSVFBF2TY8qe9cqb5NTGp+8qyiRgPpy9DUSl2djtcNUSG
         T9lw==
X-Forwarded-Encrypted: i=1; AL+hErHtIBVvUQXbWbmoFQE7fBMWn/aT8T/PXcFiDHFR1Df/UqHgof3cR8/ZeIHU8QIeaasZX8LESYJdduVO26hj@vger.kernel.org
X-Gm-Message-State: APuU4Z8+91CGSoBvSViwTt/6F9nix48S/xZ0YYbHsJaFoATMNzH5RRP0
	Osb/1t2I6iljcNhuLLqYg3BQCKe6pSADS2Qe7asjFLtcU10Q7eTYxV1ie0hyHf+/QSNJCNPm78d
	4xW8Prgn7l1qdwqsGQQDWmK+iMkWBftBSaDrXD+ItrpHXyufchKSAbQPGIdAhGmYqOfTr
X-Gm-Gg: AZFdTZdbYam1C1z8q9mfcsC9ER2jyobwBFpYNQpi3L5yVCrfiRiaoVjKyZTHIQmfv1D
	kb9HDb9TClXxK+uFOoRp5CnDYWsvKOlkFpEdGjnMiKWu41mbGd3uw32pjC9D3Hh4tcbyHjz/Pf7
	Vk1oxVvgJVLDHoay4THBXNnmmZCXX8Van/Oao0NR7vi+qFZEnKSOpHieNIGJIXbG6zPPK/XjRDd
	5+2MJ2curZH4u4iA4nsH6Lv6dehrkqfmKw7sgEBSwqynAfYaV5fAtRpsqJuS2g3bzgxyX9dd1uz
	+CFoH+gGmGCZbBhWGbgy21vLgQ/oIcchmfm7oompGF+w80PC8ujHAMTbW557LfZ9eqcVRB80tEs
	UQcS2L4xdlvOs6/WT1nPE8fy2LuyvifCSC+jCS8Nlub5WHNUtnNjpcv8rJewGlXR3OIUtE3ygSu
	KlIAIBtq4IwR9Fnv7IR1kvo2lnX0nZ9gywhA==
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507708eec.2.1796083225467;
        Mon, 30 Nov 2026 16:00:25 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507544eec.2.1796083223785;
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm94064373eec.20.2026.11.30.16.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:00:18 -0800
Subject: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
In-Reply-To: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083218; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=PXHr3luy6hphn3Aq8zVLl11u7seoBt5TmvEz18c2KKezuORFKTUcm3xqsgTgOVPO0+R5vsTs/
 x5I9ITush9xDzivC/0bHW3muACC57dCvDfuchAZoqGQwiO1BQ6s1f92
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX3WmsNPMF1iMe
 Ue898w9jpJbZE5K6bZvJ1RO4XZzYAvs26cgszsSYQg6OJT8X5cLI52Yy3h2Nw0l8vaAeL097c9p
 qjff8VVi7hjIDc2QSjYv+le6sLpNQpg=
X-Proofpoint-ORIG-GUID: WuUlUlBEz7u7wf9T299k7hfigCGXkA3I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX89eigLf3L0Xx
 qvW/YThPvA3dNpEEJQ3gE1z9y1lSIlQ5SKgWbuRp4lBBW47TkZWzwCtMcR09IFT31wYNPYbjsOp
 3zrWc0I6k7cXlDKE82qWZkXs9f7k+KoUonf8MN3eVyPflX4iZ9CJzGRVPh/VqUy55hmvZdUEiVL
 PFgf4gHDGi7Dk1EafgFI+oCHe0o7PsQfFuPwlrzN9I6JiVWZz/m/2Uxtm33hIXG3TmKGWnAfUUQ
 hmxodA68hpPerchyHhyp79hPvQIdczTyUCvKrgVfJwxen/pIkldrcnwy4pspaySkA7Q86y5qmvN
 tOVyjKf3x4W+AcoESW9kNNOboNXvX7OA19XTenAjhDdp1PpjUPZlc7+QwYB9A5qoby341N+3k/u
 0/P1isqKjLQxBPIG20CHx573s9EuFjWCPDfOM5t4j3lC/UxpWredhJarPF9h7LGe8hBhHCjjas4
 DEzc/rjDLak7GV65bOA==
X-Proofpoint-GUID: WuUlUlBEz7u7wf9T299k7hfigCGXkA3I
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e0e1b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300095

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,83 @@ &hsc_noc {
 	compatible = "qcom,mahua-hscnoc";
 };
 
+&iris {
+	compatible = "qcom,mahua-iris";
+
+	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&gcc GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun";
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx";
+
+	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core";
+
+	/delete-node/ opp-table;
+	iris_opp_table: opp-table {
+
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-338000000 {
+			opp-hz = /bits/ 64 <338000000 507000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-366000000 {
+			opp-hz = /bits/ 64 <366000000 549000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-444000000 {
+			opp-hz = /bits/ 64 <444000000 666000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333334 {
+			opp-hz = /bits/ 64 <533333334 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-655000000 {
+			opp-hz = /bits/ 64 <655000000 982000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &lpass_ag_noc {
 	compatible = "qcom,mahua-lpass-ag-noc", "qcom,glymur-lpass-ag-noc";
 };

-- 
2.34.1

