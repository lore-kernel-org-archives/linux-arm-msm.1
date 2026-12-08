Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701603;
	b=ekdGIzkUBL8bcC6rHrYVpdyLY8HWaDghu6ovQpnUxal7D1MxWDYIiJkLH+Eivj6F3GFB
	 JL8UrPFNC+phFhFUg/d8RE2xwQZKGCF5npKsSqR5k+0TMT0n4DpjmNpeNtYl//RxpEK2L
	 itTcq4hHSt0elAEyBI2l+14sl8/B021HWwTMDxv+Jd9oiZvx9uLrCfL2mPhBEaMhRhS0u
	 /ZUXX/CoTT3R9UiRKh62K+fLVoccEMt068cvzCQmGUBrVY+5PudtIporvaeXkw7oOtW2j
	 h0Znb6AO6h1aZEGzWz/SkfbOvNGrp+4dxKtcJJEOAG6VRQwSFAw8eXmKHszlFba54Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
	b=1eOMcc13VCvXEaFGapZeO+TS7dt+x9Q73QRMG63ITcHQZ8LrAaBR5lyNba9cQOXGbbmp
	 CyXXo+xG4WMMnZ860WJsazyLaGkAXAWVLGiQpZKENZiXL+tD3AQTCFyypHbiViarIWcT3
	 x+ocRyDuZkn8uCHri4AaS7k45LH2cEW7swP1geGK4KvLBUvJ3PWCtacJzPGOykpyZB93B
	 kfcj9LdIvhGUsf/6/a0PAEGjOQWwmp6Egp2tPyWR2F2LUmEVsfwMPcFvhF7LMfuwSgJWh
	 aiwTTYtU9L90xgccPvvOyrUzDYYQrSZWiuMe0dL7dgulQrgrxQmjkm2QwfE1dy310ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43319606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 03:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43319606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQDw864277
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 03:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=; b=iE+9InSBgnYGBxkk
	1C03tFfu/cxICVbz+0Rud0GotHH5IZHWIhgiNLZ18hk4iqBKhFRZH9iYFMvKhkAX
	3txFa6Pqs/zYLriBIpmd+FMvC+0+2T3tblJQvXbMTzhbjb/x1z89yo+p9t4Ss7kJ
	XHEQ80Nky3J3345liY1/KxVQc+R5aoWq66pjIXXaQFySyXzJMCrfyCmxLJEb8kCb
	X+lsobkWJ+EzpJFycdQexoUQg0A7oUKlT9ybo87/gy20YeBlJGp//r4zlRIf6gQk
	mXKxksl6Sr44PYqcoq4mM7m09X1G6a74XyLBFgLS4YmOeYFzm/FBvHNcCO9hW6AA
	I77CEA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebe0f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:46:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso38698285ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701602; x=1797306402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=ZD+jn12iUpTDVsfNvdR9zlWPtGcym0avuUksYMgrE46Hyq7yH7+YwaEAyC1fMd7nxd
         I4NWdBafV2i3xdjItLTOwFPSRHcQYGgZljbRhqWE9J9/CZV7P5Tfie432N2Z7e8ywAoh
         wApznVBg/5VYOazG718uWdr17kzJYvqfkTGE/ofypB5dVAzxwcXMUhqEjseGcKmPvalR
         p9HwYMuc0VWldujVKCR65M3SioOlUlZ+FkQMNOWwMRJOJjP68H1PFxArmWjJg7AwxsTc
         ZYTscIr7psn8UgKV5hPQg6U40nxyC3SWgyF1g1par2iS38SPu6s3ffmLyQeJIA+2sKU/
         i5BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701602; x=1797306402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=iOws1OkrA1BAwFpoX+6HOSyJ9u8kNRYRZwMzYP00af0ufs/XH/I7gQogjQpgoGhnRL
         ZciAUGiQiH3Y5iHvmbT9JV9Xn3jdGe96HXlhqr5JQcXyk5QRLO4auxWsk+iwZJHZ33Rq
         NIdSxlaxQCkppkIpOnx/WskqFwfYub0Q9j6XpNPdF0kgnhsTANbOSFh4DWBXRLGUEVNM
         JGJxM4n0AivOtqcgMAmOF/JKzAsRBsnD3V6yKz+no7zlsejIiqA66gTrD1+1Hx7Wrn/+
         M/S87sGyYKGxvPMRxfwUH6LVZwcF0f8DXE07Hs4op7chSHaC5R9yUTT5pmaHPDgp9Jzz
         WejA==
X-Forwarded-Encrypted: i=1; AL+hErF3x2WNeVJ9rGYTlvDrtiYziNf4+/xKv0twjwRku1xBYFGxHGHQ2zBmdfrSnpEppHRMvh2prBXpF/f2xqHF@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ3UWu3pxLbZofeKqHmaxUYP9FSjillqLaMhKOpkpdAYjDg+Is
	h7s2s6PMchFVYXSTXNnhiz6rqkFDGDqdtijwpuTGJ9Q/VOJJiZm5XV27sVFTDWult0WcVZ7dkiH
	BStmmBr+pXvVkDF1TIbe6+bcoCtJWl7c3lyzkLhldZx17Uf6kH/qrYCjsU1Pm9O/pGDUE
X-Gm-Gg: AZFdTZeOTuE9BH8GmdlQxzS9lgqHUaapNYEQogfUoqTmlA2WYwsKv68N8Kl8E9Iw6EW
	2HKSYDQVVcdB5CIlO7wkBp81s0wui7wKc45KpiH7RF/9wtyjO1V7RiIh5CpR0wVRVTibp8GbExO
	ZueZs+jOtk90S48pBOIW+3WvbPa4AkLCHNka+QnfQh8i6vbMPnsdlGGd2gLZ1OxAmCsJ0o4pKQS
	DaPAZKOfv8GDYSdizAnzIRHJ/XIzX/8nXfutVgjD+GGhsS49Jj8G/6JAcB58sczG3FABfAPrnx7
	n54A3/MU7O4k0/2mYQQZ32aRT4TcRfKPk4cML+3M919AX4b0sKfDgwPJX8HiawAUVtgPgsa254O
	eWKkMcarcxcSovCu0VG+d2YApmAhI16yJrTodtip/mX1wpxQU3LAOwz8WCAJm80TdM4QLnifv3l
	GGBzs3
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592825ad.20.1796701601945;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592535ad.20.1796701601485;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:55 +0530
Subject: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: -_W1fhhWPzT-ZXLw_YEne4DtpUkAp_Uh
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b177da2 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX7cYxWNR9aE7w
 sVs7hPHNMU1pqX1S0/VArI5f9uAjEDeNK0N4gH9OXhlhntXdG+f7HfLKH73I/XHhVlLF32b9PTN
 O8FNJalc34Xwr7SJzyRKP1dfvjuHtkUq7pqpbKh8inSZ/FqZTUEGt2K3/hewAWNM4jekuKS4lul
 YKjXP1Ymm4IcQDznf6i3oUNoNdmpQkES4I8LQ01zIwRc17Sqjat8cqbqphCkGgSytCP5xwtfHRw
 BJeWc8hZ8MB2mq5c8sV5aApKMhrmYv/XNDiDSqAoWKYZeccYZ+0ccyN6kIhLOFg7MpaFTL/G7rc
 zCe0fYPtnF0mAXPYDIiduaHjC04sdu8xqWq92XvlvPnJJTxFPMs3OKwF1rTCWNt3EshEBW0nKwt
 z+KvXxYlBw2Q2nxQSCKjYW41GVmY+9Otpxnz5ICY5eJhYj8aTsO7vtXeop/E3R+E3cTCoVfcMtb
 py+A/CS4tjBBPFEvsXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX07z+Okuxy33N
 0SR7eThr92N0EnxUmzmXniNKgPF+AqgMNMjOJ8UeYEed9jtdMnVNCQlYfO3mXnYut0yV2SqVQq6
 hKfLIk47mSlexiNzZ6bKtcN5eet5PT4=
X-Proofpoint-GUID: -_W1fhhWPzT-ZXLw_YEne4DtpUkAp_Uh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-shikra.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
index 5f717b0c9c3957cf6a1f3affdd0291c868fd02ad..4a58dd107b60402bf25e2a6057e13e66c1659d15 100644
--- a/drivers/clk/qcom/gcc-shikra.c
+++ b/drivers/clk/qcom/gcc-shikra.c
@@ -4056,6 +4056,7 @@ static struct gdsc gcc_pcie_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_pcie_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4068,6 +4069,7 @@ static struct gdsc gcc_usb20_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_usb20_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4080,6 +4082,7 @@ static struct gdsc gcc_usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "gcc_usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

