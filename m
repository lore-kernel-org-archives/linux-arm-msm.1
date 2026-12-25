Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216158;
	b=2vOW5CRmWpYBsMCUDKsSmaUhjxR4DrZJME46DZ0TQsPsNMxzO8vqh4KyyDTM5LlOQrjW
	 NdeKWzPwqkVAC5vauaESUXPgX38nN/JZ5MgAvUVHpYFME2QvJ0KRbSlg+sDdrZi7JuOjE
	 ICnVGXaxbnBX50ifZZfBifW14oRg0QkBYsAMbPK9/OCi8UkRb30VvIO828z3gYdXNs6g2
	 bmPJ7KSPGYn2CAjboDc7Qm/kad1iMvxj0mPAYcmX/JxUqxBimxE4h1aGz0lfbXKn6emPV
	 fKGDPeNwJhzPURwiT1MWA+ywshP8JZodnkH5X7ZlUb/ilImgJ2p+SW8RNa6QUHmy/fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
	b=2psvfb0NPJlGjncpGn5MGYLMxn0Rwy7fH1bZp9DesInWRGVekzI3JayH44Ki/xgN3e3Y
	 ynCPoEMYVu7OO+JvIeSbwG+YuFHHR50RwgQ/wQ7uFmdaY34vpnHMI2F+y95JOvJSLGYDN
	 fSfo57G55jRzwTsjabCtzIcmgQF2WQFIlLf4zlAmieH1BuOncHesThzoy5NlK2wiVeHdS
	 RlEiygRVwNJTdzxfbhX3TBbqHid4dnY1PHTA+K6b36vUuen3OxMMWFt2v1rEA7kPD9AaR
	 JuQvbepCN1qmmVlFLnMR6XZ5lOsaljemhSRwK1OZFnyQlwk1UXti7djRg0pxcK46aAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F93606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1BKl1736432
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=; b=JdchCffJV362KjZo
	rBHGuQc84raG85lFUcDWebcwr6rWGTezhcVd0j7Yd4Wg/xCuMJDTZC6umiid/V6n
	R+9CAghoZx69wC49h+DzOkgHgdx+fYfUBv9KHUfw4BtDPx1C6R+TQ7CT/Zn5NVxX
	boXeMdY4fGTTZOVbYvqLir+Z3I11eahtzozdfZQG/G25Un9hBETFFcKOr7ZoEITG
	/9Of5QRDZlM/WZFFC2deI7U9ZDnObYLg5eEnOnaeCjQrKaNpRujeIaw43W/Wg2Ll
	F0DFc6hnmuAbt4RxBEvH3ub4529BAElWqvsYyLJpMdg2xYc8/QX/C7H6ipmBxCxa
	FRYfgw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wh46y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38acecf9349so4188157eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216157; x=1798820957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=Kud7MTh39qITGz6N+iZ8X4HE88UFUhf0ChU/lTvspgNXWsegoqWvD+Uwm44snLPrz/
         ay5M9qFCwH34TwvsJkXbYjHxAb1ywSIY+l+m5sKIT4fw4BYV89Dq2kPPPda2YRWz67I5
         g7dp8UkWl8j/7JuHtYz/C0HHxmBBH6f2CJyj2oc7oFAg/kaQ4tLQPFmFSg0kM/qrTCO5
         F7YL9vvsFGrvucQMyOuvY5BpI2xVwgrldEANvYTYHtU2osK9MVQ7e4UnaJEJcYIvbJJH
         o3zrwFNQdzyUd/8GmWxy9JEdF3F1mzuwoREo6uqodPgmOOQLBuScr/r3gZuG++vQlohb
         Z2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216157; x=1798820957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=fS8/pEcnQFvoPQBZfKdPogcJdb2qLUEvx1Gk6DdgxomTC1uS/QAH+iFrjFBm2qDRkU
         VSs8a5cZIK16zIMZE7PMy7pPFQyzWK3KsHOz4FyFYnfgGEpTL6CyFP8zGk7DGaEMWxm8
         MH65EZxqDky2HXyvtMCxhJ3b03A3v8CuKYmAo8sHIpk2zo3DHIPO3FF+aCVLSdh5nn2z
         PsU0HwnCBwr0P5gljdioNyvYWuwDgadYH6PiZa4l/ker90tW2E++p9mU4VU+KO/9MvTu
         R0orM0MptIFyWeB7bjguhmL3d0iG9pRpxA7kgKQOJ27L8Y5O2LxtHUm28eVe3TtLvfyo
         q4bA==
X-Forwarded-Encrypted: i=1; AL+hErG7i/Lf4zxBvkMutsYN1H+UM/CIOa9V2c2/cyHAyqTbyuAFt9EFaHvHee4qyX8iHiCEULgozVfIwA2Ozxe2@vger.kernel.org
X-Gm-Message-State: AB4q+uHlBXRAVcKVUCG0AFhUC6NCmocTMyqpegCLvstoycj43+CL94A2
	t9Wi9zB0oTEyBKpAXY4BXP9eznBNlBUz8G5yK9gh1cbP+TIAOaOckLlVylZtcSMcGtokU5J3M9U
	bRD4WefUVMTFCBSuLoS7tFkLozu/0COSDSBCYC9kpKaQ26OZk3DLP577+l/tjk5fcKtt7
X-Gm-Gg: AZFdTZf6hk366vG1m1QBjZ9d6xD+7MfkxiBzAxX3y0oCof/dy/gkl7mBeRcxMvz/Zdy
	QEx+fZpSiEQXpUj9iBzP5CFLKEuSvEEEEr9Y8r1oP28PXIqgVz1wfypU6Txq9VAbz1VOHMlHRo8
	uEfGf10HUqHiTzxa3pF1VCJGYcJ/R7o/ph5+i/CDYO/bNKGB1DjjaAc9iNlbP8Lt7AeevOqVmxj
	bmvGw+WmlUzij3124bwxkr8TKuuxd1RoOQgAC6hUzqg1NbCHotwMmhd17+TrVhnShX4S4+meu7M
	L9zgg5ikjQLRvKdvwdSady4rm1D4Uf3rM1HLTZ4/7lSFZgvnwdvpHxKSzDMwVbCj/iNSEignXao
	TZZYwEqOsU2y/W3dCD8vkKBTDeBOx2FpKgLkwE+4dLEjLT5jgu5mmBIN/wRSXaD9Dbok9VWR+k1
	ugN6SbdK6Moei5HMs=
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191800c88.30.1798216156796;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191781c88.30.1798216156327;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:47 +0530
Subject: [PATCH v2 11/11] arm64: dts: qcom: sm8750: Add CRM property to
 dispcc node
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-11-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: jH0pDCkuygnhAvbjz_YZmYdiXlZnpvKD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX85aJ3s6Tyqoo
 fZB5c6xsXYNwP76B6wK4EJbe+E07lTbU39VWqPon90uDP4yX2Uo5V0dl08WEQ8Mjgc1ekW/6Ptl
 9VLA97JtqAMcdDCceSNi4AC6voFi1hI3Xl6bK/JCGx3Pordwcs+SHjA5TCesix/5BrbCf4kZXbZ
 2Qf9//NwtreZctIF/DrVFWrc2hMC88seMk9gFQXbvCfIKMAQWa50yhcF+3eYPNHq7XKgDeitubD
 qFON11qbGMXb2t8PSDEqJnMZ+dRaV2K3P1xhxS9wNx1SuZxZhShby19u+k9DfmwsZeqxem55Kom
 LMgwJTPvhjpejOlIRhoCnvgAi9PH9Jdc7UKwWZtUgS4WYVq2+NttUeFeotl/omC4d/B6ygP5mDM
 2C4hCfU231RravkvPutRF/Bye1lbsjgwQ348CrWqmWlQGhAXI9N9Fwed812jaXV6UKDGeJX3lMC
 IOO65R6dKacugOMhkSg==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e99dd cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: jH0pDCkuygnhAvbjz_YZmYdiXlZnpvKD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX1dqJFGa6XHyl
 t1zfZyMj59UYFMrD4EEN/GDavIYQOgmVZ/PYS5JYO22/i+P48l1lFO6Uj0ygoGU9Ire0LTrFmkw
 lPqDATriQGgZjaXnCDf14FaTEFYuEXg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

On SM8750, some display MDP clocks are controlled by display CESTA
hardware. Add the required CRM property to the dispcc node so it can
communicate with CESTA through display CRM node and control these clocks
using CESTA.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index a8e94e222f609175a3868a347ca7d7c94e3b4890..7de642fc7109a6ceba7f2957fba0e50d97be11bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3981,6 +3981,8 @@ dispcc: clock-controller@af00000 {
 			power-domains = <&rpmhpd RPMHPD_MMCX>;
 			required-opps = <&rpmhpd_opp_low_svs>;
 
+			qcom,crm = <&disp_crm>;
+
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

