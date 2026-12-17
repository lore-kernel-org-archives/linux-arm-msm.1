Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512280;
	b=otQ6/BD9i+rwT/FuRkoA3FgXG0LA0Tt7ouuHWmwc5lzitRb5wabj7cKXPsM3gz8Zl2Oq
	 Pm9MdHDVm6RUFZfZUun9D2+VtMRQXD2QxQfvsOEApd+ffvAg+iIbJf7PBpFxheFZ28Y12
	 klNW2hQHT6zqqwpdVtfobBLwIpf0pVYr65NxYrJUx4gj0HKWVjg11DKqFMzwk+c7+n7eO
	 ICnr4gNt6LE9tXUmlO2gPp61+SpgIVlP2GHIUVA7+/UREHOANEQtNNR/QlP9d5OzwM9J9
	 1fyyVxYxEP6TfAynUDKtoqx7rwJPH6CiMzcYF6N2YrRzYrvmuYMIMq8OJ3hskbOxBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
	b=R7NWXQqGsE0ITfV4icpz/kpnLAtt8f3/L5LWgNrbA62TBTH1hYq3Pksv1jR+kVogMZwf
	 jc1UJjEQqOT186sKiHbVAZr5ZyBTt52EyFkJ1n+XXfQvZeEwiLzdnxjQoUVg5w/Cw+sEQ
	 MMZpvoHhm7tOW9ZLEffySH6mRosr5AQ1C5B1UkOsqfcWZYBmaDb4rfb3l+6z2Z9PPEXl4
	 Qe88XqBOvKmtf5KVwAT6On1qb8gg2JstgnRbTANW6kV74Lm4kXRVQj6dCcKyismiE30jF
	 1pVbsdWvp+ifKecSXochjp9zH2eguO2Mwa/eBZv1cLSvQGy8pxxkz5ALkPKhthWZwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VjnHZiH/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5ruJnCk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63A3606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VjnHZiH/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5ruJnCk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVmI2376037
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=; b=VjnHZiH/ZNFhA7RA
	0OLj3Auluv1/nYvgpkKsLVNtE0ok9TYmGLA83XRTqZICvu6eRceK45gcmYjmL1ki
	zhMyrez0jg3WX55vnHhOZG+hbbvR21oEYM2me1UcTiSOoDA4maqoyjnIfdhMijEt
	U9FZwbVHJKUQDTIci2Z+HOaQirqohJuNSocFUGVfTMRFL0Yfv907ntRRDyh+obIO
	X4/fniInm8l2cb+K8rN4gOkdeBAL7PfYiFdY8zW9zCCVsQS/AgsdPB8W9Xarj4as
	WI6My9qgrioIrrZfqZCQdNvxLhkli9d10nIPz02aD89odC348+dsAbc82t2POP/3
	AlVRwg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjp88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:58 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso705194a12.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512278; x=1798117078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=R5ruJnCksCiT9hakyWmSF8oFNU1002k6/kQJmL447Rx4Pwa3/fndKJJWNnrkZ9UhQX
         OEO0hRSKp2NCBKua915GMiSfnhi/O1FrMNml69JFv850KyeU7SB8wiHNusYT3KfaS4O2
         uRbB54lgCBAcPhy9aalQPU93SU3RAjKOXoW8IATWnPV641PzXlwTZjr/1K6MTb+tfp/l
         VisM1Z3zNrqCkM13buIg+0CGVCt5n459/ysN96dk7KN9xZBp5AZj1RckuJhKLqxzD4aL
         dIg59gVBTaiQ9pZD/tVzRg1z1AXOr/yKzfbfPU78+e4XAmjOcl0kF+Nh6GMow477jx+O
         rkHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512278; x=1798117078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=Vzo8fSLxG88PTBaV/17jeapDZtkKyFz0ZLufRVp1WhtcYw9MLsvCou/B/kkuxTPWkT
         ZHw6z2hygpZJ3UXu9QRBLN3aeSmXThISniCLSB09t3HGZ6MGfQuhiDg9ZTOMGgrigPvq
         MHulA96INSfG7ryXvcYOB5+h3ki/idZseetMm7QWJYvFx6u/oGoX+gECbTsdAsH7PL+F
         GyJHyDNhMUnIpSTlT0lOmV8jnRvnc4u8YycDemWHuAzu6b+3iYBXDmtIwswsP1yaj2Xg
         qi3s0mFD4jHtOuerDy0yx7kJSimTcdkwsMTPBSD0xVwgvEIk95RWl+wiQc7BFJpjqTI+
         7Pcw==
X-Gm-Message-State: AB4q+uFk1s0JwFt77Ps8ftw67bHzyVKb6VFVB0dXz2PfMKX9SZtpkn1C
	5RTYTlehgo5/hOy5q1T9sMHNgR4nleNPYHOWQoO7dxxGMNEunG7JP4tKfZHqG6u0iAfwbDEAvyY
	+q6GbWivHlPvqRj8QoTNNlsj/wvZFHZPmMWRAFn5Sa/GZPyrPRxhaZcmTeXVUgPja8ga/
X-Gm-Gg: AZFdTZd/ZNeTTRDQk9WUEewdYrzt+i4RUwGyAMqfxq9wwrTXaZX9nNtKfQrsp/2Rg5B
	vCqGyTuSj930ApOYqJBD/pInu0/XyECcnW8fNVugxUrluYc26T1LTGoyJQz9caKDBx69OFFEr8a
	hXqMnbBEnk3NZVTXgNy3IZ5Tl4Fc6hjUHR50IknHdNPxq+bXDD4BFu64cDlcj+MR/eI2hz/dvHQ
	Zmbi2NfEqM7Ri+yVWpgHQWAEN503L3Lo4yWYUWlWxvdxn3WZ+RD4mde7n37btoqmKqFLU7XFL8h
	+0vHcYSH+He3UBfWtMdWwnxOFDSmQHtohNlIJhfwo9nQ96lm3pwvq5dQuYHedREIFUSg3cSqKkb
	wmZ1gSqkIzqyCpvqDOIE2aanRSfdH/0fEze8jmBUfVVTHzJWiU2AIdVCHmhLQpIs9xLjOeQzn4A
	5m+o+PqPBBs3s=
X-Received: by 2002:a05:6a21:32a1:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-429e8d99044mr2002380637.37.1797512278229;
        Thu, 17 Dec 2026 04:57:58 -0800 (PST)
X-Received: by 2002:a05:6a21:32a1:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-429e8d99044mr2002346637.37.1797512277737;
        Thu, 17 Dec 2026 04:57:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:57 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:09 +0530
Subject: [PATCH v9 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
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
Message-Id: <20261217-glymur-phy-v3-v9-6-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=2225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TAfLmMqNe5RkPooSB2dMvOxRCUQTaVYXzounaJJCseY=;
 b=onGC9K78azVl87vj1vebrjIFfITyMPJoxfnB8WDIWwB8+lpPkjfLANFVWD4KYx2dKH9XUzETH
 HcKV4nqxb7+BI/2okXndBxVdXyMSDD4ad8nGS+oaQ0RBkqeOa37bigC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX8mbZaCu6fYu2
 +rBMWgBy+5o7EHp/AF7Ai3ONgJt+vFvkv1sdcg3yXmK0FRRrUVkBH5VAMpLtkHx3ehnX8mdw7Yt
 uLub9fWCZwPBI7lnZt3VzoimJDd+4Qk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXxlJTwPaY2s6G
 h0VSeBSBawt6EGAFgIV1IPY8KTIy67kEXzP7krwKW9NCJ65UUlQGpiQ/uI7Rgx7uZpQEq7IcA7K
 2YTu5GgHrv9c8v5fSxDnaL/MKT3ComDo7fRovheLJFUVITI9P20oFDTmkcVTL/8EpFwwaW5H9Pl
 V5Tqg0OyFnDXns0rkCufTYLGSyS/YpzVt4Nkf0xGCaWKgciSoA6xDno3DWZTygNZtVfeTh40IAc
 aAsd8s8lyrtQUcctkRDEZmZUDQWJ5Nw8okL8wuuibu7KMENr6RUWxGVwnnK9w9GCdUb6j/F6mvg
 VT02j5EeERHO59QGpi41O5aCEL4bGgkSBN12G/v+QZ1H6ToVj0Fl33VKUCZXcZE+Ah18tO9p6op
 2DFl6GitaA/2Ah6MfXn4nZD8smXZYh+TEhlTucPA9/BXA2F5slIqIGmTltiUWdFP05bbAlKjTEz
 rY7HAmNqD3tAQacJffw==
X-Proofpoint-ORIG-GUID: BA6mhjZMBtDjg1XkiYMFdTgW7_IXw61E
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23dc56 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=8NPMywkJlYXOCH8jTggA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: BA6mhjZMBtDjg1XkiYMFdTgW7_IXw61E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

The Glymur (V8) DP PHY was using qmp_dp_v6_pre_emphasis_hbr_rbr as its
pre_emphasis_hbr_rbr table, which was designed for the V6 PHY and carries
different values for the V8 silicon.

Add a new qmp_dp_v8_pre_emphasis_hbr_rbr table with the correct V8
pre-emphasis coefficients and wire it into glymur_usb3dpphy_cfg, replacing
qmp_dp_v6_pre_emphasis_hbr_rbr.

Without the correct v8 pre-emphasis table the following issues can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
  mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..954272a59808 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,13 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_pre_emphasis_hbr_rbr[4][4] = {
+	{ 0x20, 0x2d, 0x34, 0x3b },
+	{ 0x20, 0x2e, 0x35, 0xff },
+	{ 0x20, 0x2e, 0xff, 0xff },
+	{ 0x22, 0xff, 0xff, 0xff }
+};
+
 struct qmp_combo_lane_mapping {
 	unsigned int lanes_count;
 	enum typec_orientation orientation;
@@ -3460,7 +3467,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 

-- 
2.34.1

