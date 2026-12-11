Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011083;
	b=dACuOsHFVogLJEtGuQygW1FCVMH2Bt5Lm29QHh+OolnoGZHxoBezban2touNIczwfkzX
	 8BqLrZQi6I36out8ZUkD/KKYnrDXMkLTNc4aJrvUchDaheOw3co0Q4J1QLZ6Z/kwZRbG5
	 QsGxo2in1JSqowZifh3uxxolKO2JU6iX/XJokfbwiQjwlA2jY7tZbyfWEE28fZ/3BCyid
	 NPZi5/7pkV8uOV7xiAa5aVjuuDvbNKgn8pObuwYwr9B65XA8An2vEYaifV+yUfzs7ptSv
	 sxaYQbJspb+DeuRhM/HAIpxYRcpN7WkJ+WvpiAVcfwAX7AtNWEXhdRuw2w27rP9ocRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
	b=s6jwj5D+lB60ILLF8rohgG1fZ87Y0T+RNNsVckLwJbmLMRab+sKunlxsk3naOMS7/Ymr
	 Y7KptVFgbyeHao7Ngcb38z/wVYsHgJlGI3KfXdcXrgapn9L0DLHaHkf2R8g6JarzaBeux
	 QKFNKdOgNTJ/HKKb8HbocDgQb71n2IzmbssNOy8w0kZtTbdfGbdu2hQ78EFcc5uRPnOku
	 +IuHo5rSvitgNqSuCXLNjJ5fKdyW4u7uOZAFQL9snjTEYPAw7Hf3Qc4RNyIuVsV2waGEU
	 h2COnqP86xAmQkxaAcgjiB1Y+wKFPOx88EA7YgOagCZJyO01NhF/B81ISAi8J1K7ghA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a3J/kzHH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgLqzMab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF09606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF09606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3J/kzHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgLqzMab
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuK9u2553278
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ljzEvr4jjo6hj32Bwjtv3w
	+JG7nXXx87TNBxLnn60iA=; b=a3J/kzHH5ekqc7+7NVmlkwIJLUq/4eAmeRa8sk
	PVvykEUogzYaH+d6xl4NK6nNzOOpB+veLX3mAEyZGo4gFF8r9xnCIMEZFDLoLGRH
	064tE9TCl6tkEDxNUz9vcAGxedA7kZCJ7p7teNfgPA7UoTovRkCeRRTwPWyqBcyE
	TJo1+Wzhd3EhcrXWkb1sBSxCWoDYlT852p8EU6Nh7JU14hUHFgHWOCjwoMr0f6ET
	AqnKtdW1wqrDjn1b8t3L/z4iJIYwvY2GS8RGT9b0jgiJK1+59Vh8FPuBK8LuWlOZ
	vQ4J4ivqLKaRm90ZMmDaoLmaPcbBpAu8iSy7e9cpFAOqEo0A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2j5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:41 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso789552b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011081; x=1797615881; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=JgLqzMabkoYpxFEo/7+0QNGairwQi+YxmnS5WfhUPoYL0rzuX83M3PAyiCkTxzn43Q
         YzsDOqGfvXBy03BOmAnLMtE2/v4nNuU+ljOIgncVyOVeKkrU6tKreVNRSEF8DZJJYc5F
         7HPx9+JWdQ/MxG72mCMFClz9KDVojUDZ7npJcfKfrMBWmhYKhdRMbxmEV3f/KX/nNP2h
         LwPMPPgwOQQ2X8ca9AHv82YkVdENfg4yzHsI7VsFjxwikCpgs6pXyge2cmN0Psxdcd3Q
         ZHLvyT+hqXYfCHtL3Q9AytzUaWhNiZ1M7XwVZL6ROEfF9IPE6556s/rN4zBQmbTJTkD9
         aBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011081; x=1797615881;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=reOPyvHfxSMRuq+NDkXEZCs1Nyibtrjo9i1Ly84cQvzZ5DcFF0MMY6A72AXb6eEGOZ
         O1yTwuCU+RbUEVX4v5l6b/3e1opx3C9QVlfNFJBvBZYBoMCgScdcq3/meWL3OBGyVTW2
         XiaofzUanKLHwErONBc2d5taPPDfHn/KyQWHCSpPGVDptqzsXGouLbm4ng3waXNLqcDy
         r/3EHUrmkagKIP26BA+2nxLq2avxDA4TEcV2/1MdZefG4GBbeUWEYmUK2fgcyjFdgrWI
         klEn/TemXmf9EwVWUE0nSn8YcyOoQkMKmAQ+BrJpgz/O6tWOLcBDdHIx17IsN+Fnt7f+
         eccQ==
X-Forwarded-Encrypted: i=1; AL+hErE7SB6q472ff9pB4klqmDpmF0gkEwX7Lb4KVD5HTZnwE2MIX39l1UsbgWj75Cfe/1e78NFz9CE5qcb49hZB@vger.kernel.org
X-Gm-Message-State: AB4q+uG+j8/ZTV11ABquU+I+F1oJNdIIibelLJ0OLeIdNWaTesNEFERq
	M5qpGycwo56sqO25ADzP3Xdbsq3Eqq9+rDpPawpy26SzLAAGaDwczGylwygSRdiboKe06JXPoRD
	6v9+8c+NPg3JFuQ4eS3OEsF9dOFnCB/llrvzkEW8LJJ0CL3IRblqpiu5N+/T+Tz5dXrwj
X-Gm-Gg: AZFdTZfiVHaK3DTuRI472pExFeSQG8rDE6WwJXo+KS6/Nsc3XSwyTOouKn1Mk8I5HVc
	V1F+ZbDroLnV474CRwsO0rPJ8aV08strN4bp+nAX5X6/dJWcTlHXIBHj1I/9uGjW1QDk/E+hrYg
	iGTKZFui5g/JEEH1MHUJIfEkBrVCDpvsC/y9WJnHKnn0X3mqy3VrPzMVsjVp5pIUOvfPYutcXv8
	Ss9zaIqPXJftp1yOFFFLq45KDkiqWInduGm4xKgyMg4+VnEhMpvbBFUJnZ/knUltzfc1W/Fb7gS
	r8FPi4GRwe3HvZMyRH4ez9IcIwzXEfsTugcJlW2tAV3OrXGHRhxPrU1K7VsYaD6DWePyBkoLeIX
	S2yRMuKkHG3QXHDBigt2pMXnhpXWCHsBcYNZVD2Zw7zUDllMcVL25NWZOHxYQq9qbo61gaiVX6Z
	XL4Aj6nIA=
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314370b3a.43.1797011081059;
        Fri, 11 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314355b3a.43.1797011080489;
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Subject: [PATCH v4 0/8] soc: qcom: geni: Derive SE clock configuration from
 OPP table on SA8255P
Date: Fri, 11 Dec 2026 23:14:28 +0530
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH02HGsC/53PTU7DMBAF4KtUXuPKM2kdzIp7oMryz4QakjjYq
 VVU5e44rYRYwKJsRnrS03wzF5YpBcrsaXNhiUrIIY417B42zB3N+Eo8+JoZCpTiUey5r/1C2vX
 veqLU6dn2uktxuCUfBxNGHadJz8b2xLFDZXyDiNKwunRK1IXzFXw53HI+2Tdy86qsjWPIc0yf1
 4sKrL1/4wW44BKgBWPBeUfPMeftx8n0Lg7Dtg623lDwh4Lt3QpWRSiQqvWWrMA/lOZbAQH3/9J
 UZe8NCCVx1zj1i7IsyxcCaA0N0QEAAA==
X-Change-ID: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4526;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=gwFOukTbqSk4rQUGeg8lL2ReyOCY4GDupNpX0LxBeXs=;
 b=LJp59xTqoUmw6pi0uqJ07Jb/KuKV2KJnN0t7KYXMGiXGfJe5BJOEtUVVZo+1prZjYZPtwOCGx
 JeXIX1SXeVeCtB5YmxUfZJhWfhh3iGii6PanZaooNRYCeWt4A5vqe/E
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9/Y021debw/3
 fyCL/eUMdJh1e+vb8o6FOYA01DdDjNf/cqlP43Byf4Zc1IggRkUhyTm6n3JPz/Xv9XxRIXfzI1L
 gzHnzBGS9tDm9e4vcQqg8QB5b6Gfw88=
X-Proofpoint-ORIG-GUID: fm6LGSlnPmpmO_jkOu2R-bLpM-0q1IcN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX+OW0wE6+YNlr
 8AJjfbgjYN1+lk7INaPukSDBYrCi6zHw8lS8Bxu4QN+o00oWcV8ILC4erj99/KxpHwNBQrXE2lC
 iDLQN1ejp8I+bGIesRNoZ/Js0c8CHN/mN2ezvfR2xA3P6FFF5kVkKPUgRp1e+8S5hgghLOiwR2H
 yM8etnIns6WxD2mBYE691IqWJRAOoSjdJ0CQyDK0ISlSQ9q3QfGLsqe48zCyaDIBAjcmb1CqTtK
 eutXiejbPdYqPrHmn/qZV8nrvFPryp/CneyA1DPoegQO+M1v0WRS0TQvSatcFyw9o/GSzWgJ6I9
 ZwY3bjzUySbxf/Dgc0I5FsWrsmYtqMTFrpnZlmbS/2rSE2JMWzF3PqbPTl+fD2g0NsNIy2nACqt
 SA3jdNGs1mDUtAUFbNR8TYaWCFOxAf8dZ8nt6XNjLVloOHKcMKH84TGhuPo60RFDp2H/CfPuq1r
 IsUy45Y2cpqAd3emqDA==
X-Proofpoint-GUID: fm6LGSlnPmpmO_jkOu2R-bLpM-0q1IcN
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c368a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2LTROXezBIF7KgQVBLEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

On firmware-managed platforms such as SA8255P, there is no Linux clock
handler available to determine the appropriate SE source clock, source
clock index, and divider values for a requested protocol frequency.
However, these parameters are required when programming GSI TREs, where
the hardware expects an explicit clock source selection and divider
configuration for the serial engine.

In contrast, platforms using Linux-managed clocks derive these
parameters through geni_se_clk_freq_match() using the source clock
information stored in clk_perf_tbl. Since the firmware-managed path
lacks equivalent clock information, protocol drivers cannot reuse the
existing frequency matching logic and instead rely on a direct mapping
between protocol-requested frequencies and performance levels. This
creates a separate clock configuration flow and prevents
firmware-managed platforms from deriving the actual SE clock parameters
required for GSI TRE programming.

To address this limitation, the performance-domain OPP table is treated
as the representation of SE-supported source clock frequencies. During
geni_se_domain_attach(), the OPP entries are used to populate
clk_perf_tbl and related clock performance data, allowing
firmware-managed platforms to leverage the same clock frequency matching
infrastructure used by Linux-managed platforms.

With this change, protocol drivers can use geni_se_clk_freq_match() to
select the closest supported source clock frequency for a requested
protocol rate, derive the corresponding source clock index and divider
values required for GSI TRE programming, and apply the matched clock
through the OPP framework. This removes the dependency on direct
protocol-frequency-to-performance-level mappings and provides a common
clock selection and configuration mechanism across both firmware-managed
and Linux-managed GENI deployments.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v4:
- Collect Reviewed-by tags from Mukesh Kumar Savaliya on the geni-se
  clk_perf_tbl and I2C OPP vote patches.
- Rebase onto next-20261211.
- Link to v3: https://patch.msgid.link/20261015-derive_clk_perf_tbl_from_perf_domain_opp_table-v3-0-5da1096243c9@oss.qualcomm.com

Changes in v3:
- Added a return check for set_rate.
- Remove redundant source-frequency fields from clock tables.
- Store the validated frequency in gi2c->src_freq.
- Use it for OPP configuration and runtime resume.
- Preserve exact source-frequency validation.
- Simplify OPP level iteration in geni_se_domain_attach().
- Keep level initialisation outside the loop.
- Increment level explicitly after processing each OPP.
- Link to v2: https://patch.msgid.link/20260827-derive_clk_perf_tbl_from_perf_domain_opp_table-v2-0-091697dbeb02@oss.qualcomm.com

Changes in v2:
- Add new patch to remove OPP rate reset from resource deactivation
- Add new patch to vote source frequency via OPP for I2C
- Compress the SPI, I2C and serial commit messages per review feedback
- Drop a stray blank line before trace_geni_i2c_bus_setup() in the
  I2C resource-initialization helper commit.
- Link to v1: https://patch.msgid.link/20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-v1-0-61171ab1cdce@oss.qualcomm.com

---
Praveen Talari (8):
      soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies from perf OPP table
      soc: qcom: geni-se: Add helper to set SE clock rate via OPP
      soc: qcom: geni-se: Remove OPP rate reset from resource deactivation
      serial: qcom-geni: Use geni_se_set_rate() for source clock configuration
      spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency
      i2c: qcom-geni: Vote for SE clock rate using OPP
      i2c: qcom-geni: Use common GENI resource initialization helper
      i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

 drivers/i2c/busses/i2c-qcom-geni.c    | 58 ++++++++++++++++----------------
 drivers/soc/qcom/qcom-geni-se.c       | 63 +++++++++++++++++++++++++++++++----
 drivers/spi/spi-geni-qcom.c           | 24 ++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++-------
 include/linux/soc/qcom/geni-se.h      |  2 ++
 5 files changed, 113 insertions(+), 60 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>

