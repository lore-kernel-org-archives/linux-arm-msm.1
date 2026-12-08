Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701596;
	b=jn/1xNgy5gRdnBWvnmZnc7mJtjkhb2yxkHgHIEzUL8hXXyhFXEPhMCrU4XFqexRglu7I
	 L5f0oK7bKRyXTx4cmH59wgTHLW1kM5m3QHFhlFH5FRuUn1mC37XsivWvvOVKnWly1vGKY
	 q/9t49+VIrHCJoU3DwpFprzyxiEfVbQ+bDZAJBSSx6Dw1MB6G/562hEMJxBw8kVDxNE1Y
	 4bh/8OL1j1RXuRDwm0PjAZPYvAvI+5qLVRmGc4Vwtp/cl1B1dsvA3e9ifbAtfCZX5pz7g
	 xd8oRDnFHluP68ZaZ1REBspdIZjmQ/MyiFhU/obXrYmR1w0lDU6VX0JFREaaYsT3tDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
	b=sazeOdukqIvJ1BBGyrMTXFvqhjozv9PGttuPgf/vqg2QMNfJjhumWv6k+AVsqRoje7rX
	 djxSH7NkFleFbKHFtyjrP5JD99FY8DXB26tVRxGSSVcxA31fb4OfE8+tprh1jsr4pOvOh
	 Ge/grNaizL0TUmr8RzdAfUrD5u/JoGqe+fEJL2NB49fKLh6KymdonugRebviAZdPqrfgW
	 U7SIr/xq4s/peOS3Jz8uWx0gHhR1lrdWJdnCk8ZRUbm3zmER6mdUb/9r0xz1KxaNqkfqs
	 nJQtSQWHP/gdKxazocecXy1SxM940jVbsIvjtbqfrqRaNLFqKQul9TzhfNY01shvd2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE578606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 03:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE578606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDOgb864207
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 03:46:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=; b=WC9VPHHlXfrCBT/4
	if3vyQVoHKFA3Tcun4J+VPIKr5KLUNtwenHvLMsQIvrh5ex4kuU5S4KIouCxL87e
	dzVVbzF+dSTsOgdVWelsYVaMjIXlDAk4Cjsz272+q9+T+99rdz7lHNNvNBBL1oOv
	eJGZ50NwQsnMXy97vkFWBjQ5okaQ4x4FUBQUc8S55a0OwGTPnP+8g9g15fkKTFK4
	ekBl6JT85NcqQYM8g4LzXfgaPuqc4wOhIr9f+UjXTkIYMa0eif0ucRFNQVkI3jLd
	ySWuGK8NuwdY3Os/tgKehjGmBSw47YitMagZqgpI7kVKHz+mr0ottaStKtvfE0HP
	j1RmTg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebdys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:46:35 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso37931625ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701594; x=1797306394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=HaFMv4EQbLJ1dICD9SPFXoNMqYsBtq4J2zxvOIbpX343WFqm7TNNes852Is4RTMF7H
         L6huBE/pW5eojsMKhuvBfHkx8S05FDuMl226SgmJUQMI4y78h2Lni4GyMs9IGcqff4ol
         NaSZQvU8Sbpiy4yHfyqZxF7N8GahSkbma+dhGAs3n9wY21XmXtW3FYqvzT9z7SaKwNz2
         94jArp/27Oa3NPkfTqF+MNO4sUb7fhlhixhln0HFBrnQQch0/ExmAOOHPoempwBiXvKo
         zInmcNH5EAlXQ69lJIg4LmIAEokavPkTKF9Dz8aIa6uAzybl+tBDWjhwTopbRrUrAa+0
         uMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701594; x=1797306394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=KKsN43K7p2buWBySUxJvlQt3YifZu6G8jouP4f3KrmFaYlm+zKQsZYveeQLUuZ4gVC
         Hmm+dyystQwNHizttb8BQzHxRk47CZd9nr1UaiBx3Ha2/EPOvRpsSz07/ERpba/7/pXb
         hSU0fD+3FZvvPhhBH5Qv0S5b6wGgTFntCMS2U44SFSUWsz9foPqGnG5jxwGoaTQz2S3p
         yBQuT2kzGQxGlHf4zcoLhDUpJAYlMo3P4Z50ftlBOe4SCkilLtZQhOHwf8RtqY8ALJQK
         /Dcki96rCYx9rKss0Zjnung6UOquCkBdOx+KdeRfZFx8UXPSmWKhsJKHosRqTfip0YPx
         EwpA==
X-Forwarded-Encrypted: i=1; AL+hErFiGN4IPbW5L+AxSTvgyUXpT0rFCOGSHCUtaUZ2aNlYxiLWcToGQDrIsD6aqGIqCNPEnbiQbjLBwXh+mng3@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ4KDcbCWaGBVJ8ZDfIrVgFHGUgYsEo7WUrdXWNft/+I7aD14o
	8n9eNLc0f9dMndngthCK1mDJvzCVqreeSDkufyYNMXCArvHVunok+iVr1hJIHDUAcA8bwUROOG4
	bqqCcF1Z4xQovlfAR6fo+LnQ7hL/7STezpan83sXAeeRVGnIe4GNcoG+GUXmRm8WzEi+y
X-Gm-Gg: AZFdTZdIUA5RMtuyRi6nBgTzO4xYcEO9Qx1cqp34QfLPLURJoguUruTv8TMrtkBEXGy
	U8TWiIR8FEQxFsjD+fmrGp8Y2gp9YDuBmeWE0ApGlNKnWECNGDhT+yXVkSd85f8Lxogxyzuoy0G
	dDPip/B8MX9nQiNogvl9/Bi+VIjP+O6ZoC306z2dpjhf0Y0qFnK0Z4VbLKLoSIQHObDSMNA8rCy
	AvT9LdzaLf87zHN/tZmoRKQgmPhVdlOFwJKluxbHG3OlU4XEmh2KukfZJmn5HetMcnrPGwfjQ5E
	SKKlD7+v8kgGRXtP7mRCVwZcGL8itg8kvvrhCDLYYjUbnbhNexvFLD4V4raf/9tP703w/W0H4z5
	o2Zmvta/VLoEXlZSVtgoDYRoQKy3s2cKXSh4bQVULEhFyv1djN/yUbTWl6mqyOA4oz6KT83vZLu
	Mks7q3
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131978045ad.62.1796701594299;
        Mon, 07 Dec 2026 19:46:34 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131977575ad.62.1796701593803;
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:54 +0530
Subject: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: sJgycVIXxXn7u7dTuvC6s1WOYhu6xoU6
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b177d9b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX9zGFc/oijRPq
 U3gcyh+wSZ0Q9vsJxZhQ2nnFsXlL+poaNkAypQnSNVxdEtFAF2tGe5uEAiqg++gV6jT6lWAYHwR
 9qXbuLfyyrtG8hSnPB1aA0vt8dahdKCPlaSbCqlqEG8qK33yT46W5YIFA6qLks4dJgtG6Ki+Z5P
 /mHAehaWAoQnj6zNxVYJUl7D63PyfG9ApCJbLQ1zLcQnwuzSjXTmsZ2K+z7/btF5PuRp19wk0aZ
 SuoqGnnVGkFr4bA4Ur9iJQPsaW5sjbk3bJgVZCkSQ225ec0Uyd3oBKDq10ho9Lv+bEbcGZGnO7W
 VptJoVtSDx2l7K2VRehwm8U5SLLGJuQTPxLyuo4cwgIIyGURU9j9GIW+WW2zKakcZlmRE6ZFVJ1
 ZEVqXCfLmX0XFB/7Il/qYm/JxX4Inb/xOvpdlCWERNFN6TTo8diVLCA0/ezGuCX89ic6g+CvLLQ
 M4Foec0WX6CGXloFNlA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX/Tgv4zU4dSOw
 A0T2TUtn4zExkaBcPW+upkn47ouKFUfdrwCBb94y0aYcPCkdru/kYz/30efwhXrXQvUhhxv9dCY
 hMU2jTsADihjBJjMPLnZTW9dXC4p4Ac=
X-Proofpoint-GUID: sJgycVIXxXn7u7dTuvC6s1WOYhu6xoU6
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
 drivers/clk/qcom/gcc-qcs615.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-qcs615.c b/drivers/clk/qcom/gcc-qcs615.c
index 4c7d44187dae420d8e7358b0caff8b26723286e9..db0d8fa2555e24fa7c16715762254d715ff21239 100644
--- a/drivers/clk/qcom/gcc-qcs615.c
+++ b/drivers/clk/qcom/gcc-qcs615.c
@@ -2654,6 +2654,7 @@ static struct gdsc pcie_0_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "pcie_0_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2676,6 +2677,7 @@ static struct gdsc usb20_sec_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb20_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2687,6 +2689,7 @@ static struct gdsc usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };

-- 
2.56.1

