Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678789;
	b=Zb2v8r4pmJuPAm4AdDkyTByFi7/BPyzb2n0OcGaYcGMbkqWACZTZ3IijI28qmlq2xlUh
	 JacEsSrnwM85Wc8/OdlmNbr/JuDvwP4wj8qFYcfyuAZFEnzRXEnEzMhTYI3+NVm+SIk98
	 dleYNzNlYhJkFJLEv0xMYYNs+v+wtPus6OgunHvcMBfiDIwNp/0fVOrUI4Z34DcMfcv0w
	 xnR1byOQ/o8RPTn77OiczYS361DR4XI67gFHC27P0NzoHc3Zh8fdXnvYB+G/Cyx3gS0N/
	 42saC5ATI7qu4GNpX3OTZgjvTF8Iz7RaT0gA7usc88WMg2Z8SXROlwnqueZXSBz7AJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
	b=Pf3S95jpJmLbXsE+IWFdhh7YQ6ude5BqBA/Q0lzwN1ZSvJsieQAfpBmBG2qJCdpT2cOm
	 Nx5OnN/mg64CPU6GHuk1ylOYRRBVpWAGl7HTU3zFDknievobrx7XDLvPS4uik7Ol8d9bN
	 /3yV6X37oUmjCi/8R++iF0kaRwOVa0yrOCfIkV7jOumcrlJ8od4ZyibT0XaQMvGELIjDO
	 7OzhW5nIxKuk+eqt6E7oBWB9qyFwb7BXp8BkfPtKBDmraOjV4cGE+EQDZdZfobpn44plB
	 mp9bgiVZL4piC0/tqzmplsBhWL+Jg3p3rWwD9yMYoGTwiN2NDia47egHws0QCplYduQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BGoYqgec;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LLh3EdVl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61AF606A68C
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61AF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BGoYqgec;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LLh3EdVl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tt2v425872
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=; b=BGoYqgecBbD7wBQj
	uOIVUtifmEmNn261w05jgeROolqpdXH2tIthwBEBRpDOcxBbH50opT6BHYi+8uZ1
	0L0XjXMba8t8NLrwvbwbpAQ4WR19vxpr4RdFGWftWsVOiKoTbo6RK9VKyUmZ35Qc
	3n9XFDjkVk8al4UOYgCD+Wk2MTHvdybG48iLJDRu+O6zew38IXMx/bizwGARtuQl
	TkQKPi/jAXgepHzOuL+vrOsc+4r6uW9QtAj/RM0MApjTZk6UVL7X6ubeDmMQP2TP
	CBWLRj4Tt19DKaF3cpmD4IdKwWH5p5Eh/ctEiqYpoFoGzBelUZv5oj9b2CFWpZJ7
	GRzNJw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrry3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso511159785a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678787; x=1798283587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
        b=LLh3EdVlihBxHw43Is78pcBNKaqclADZ2qwSeFJBY8CQH6RsqqRaXOqvvnGN3Zg1We
         g2bvnofb9mzjOBqLNjFfSpDqeMzEuiE1AfV4jhxSjpoQyn0JU0N+Jdmf8UDqEsnyqnUB
         gLH4duyVtQ9Nkbf+maVyOJAsPXieT6mj35o3PiztZsg/hItwb+ZbMPpXmr4BROXUK5nj
         7Zb1J5t8EuoaciA+BImIMo8XnKlf66kCNrtK14zjbwmMYhi4Ivc7cCurp15Ko6EEcZLN
         rlnJoro/5LOko3Pl0K+mE7b8yNl+c61Ty2yf/64irrQwp4X4EzlF3WSH2q8Jd69P2aR7
         gBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678787; x=1798283587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
        b=rlMyCZh4qz75fAFicP6Xv0pXe6wPn0E/GqbdwYy0JO6bsMKFs8gu77pl1zC4zLo0NV
         Tsix1d4Vf3Sg7Dqn61ZqN4L+n5oCQu0CZIFqGYfFHjKAj6LPhYOZm6/XqRGpzsMT9uUS
         jq6YP+Iz+hgemkdI869CVf23hYsyTd57C8PW2ZAjyNBHaRrF7Wz4rHhDAg+rvElRv8Zc
         ing7kRM4iCGLEIa6QFu/KpP3hQfkv40pNhM5ljbWlU8ep9k+rCk8HE+5dIHDmtBUHvC/
         C3l7CtzfodLn0te8cFwU6mum5fKK3jxqBrHChsqELnVyuXgnpuMW3syTq+K5qwf9KLSf
         qboQ==
X-Gm-Message-State: AB4q+uEqyGf/jU2NL0dXUDCmKsk5tIUtt/LvtCkyFh7//zPrgTq2X7RX
	4has0e0uTZX7sAPwp9ZWSKF5F9GneUbtUtKNePp2lYsGWr0xiwOmKUrB+gF6VmH4GIT9vVPaVLh
	LqTX9FggBY3k7Gj4r/CSgtqx5vhLtQD/XI4wpZIu3MyPV7uKCrriUGQXO6f6BQIIiPZMH
X-Gm-Gg: AZFdTZdLKylavhccOOR70e2ndg/6kRopsGR7DWqrS9Qin6U38+1H2E7GG+8+Wqp0Q/Y
	1DBK9b77W7Hj5zU34k4vK2SRIlodn2aquCi9PC+jjqommXDzpXtCJgOO7af6IbyDExH/2AdwtBX
	/d2YLfj3oGpRbjUsiN/sUiN2RrGjo7wjlAmZEPHdrrhJ3HFuLc16kPaGNLdaoAVYytS9KjkVr7v
	CyEEawKKHrlmFbl3Vsbz3NY+HC+JBZJ4oG0W+L8qOdlRMRF0nycwcYi8Trx6ff6S87HA+rflBZF
	JvIN/PCLQWQozqSahfDq2AhdlpG3yGof1j2PEc5k6WE0gbQtXaXz988ReNZ2I90hrQX5IDMaEKk
	XCWtlzd53RYx0wH9ZPaGrE99V3gFINHq6W7tRMLpDk9LoNgM6JBIof1ked6wkhbQ4LJItGDngEV
	TpVxOnfgDjyqh+ZinRbxs0Y7gOo71/oNbdN9d+PRaJvWSqNVdogQFlLGIPjkuIhpLtH+DTJLz9
X-Received: by 2002:a05:620a:2a0c:b0:949:5e61:97f with SMTP id af79cd13be357-951dea5f6e6mr250044185a.69.1797678786907;
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
X-Received: by 2002:a05:620a:2a0c:b0:949:5e61:97f with SMTP id af79cd13be357-951dea5f6e6mr250041285a.69.1797678786395;
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:57 +0200
Subject: [PATCH v4 1/6] backlight: qcom-wled: fix string detection
 brightness on WLED5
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
Message-Id: <20261219-sm8150-display-card-v4-1-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5210;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oj3Vfz/s0LUp4lv3/cV9ZvgTGuyfd2NsN6+qoQCz74Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma5iCItKqEgM4oPneovQY4t0Jv6QorBbgcqr
 95tlyBwtAmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuQAKCRCLPIo+Aiko
 1cK5CACneiUxJ0DcnKXV08eMrNKaGM1v9ryzWNRJmfh8gLCOX5nEMkNFHCL6/mQREwtkaXZxLw2
 EUqaODjYjwqn9xOnws40z7B/QtDDLeBR5m0Pr4DL+aMO8A9s3JyIfLRJai3DXvUm3u48uTRoal5
 p0uMAvpfpd7afIuWYSOftXMBbkkep3SWtm2aC2qFNGSv/Hqx0CPQ1Njk9ifgdbSeMtud/tqM0Ro
 +C+mEAR5aoZyFF8CeV9tz4bWwNWDDOxep0ek3c5PZsTNBMfFKYt5SoO+0CY/Sb5Ji3qlMr/edmI
 KAc0wPqrwfIOfoePUHwaLv63CDJpQvkk/SYSOv25tUUXVfNB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+0AJT9v46QYe
 lIbTLUuZfSf5APsBEAVixmevZxNUlTA7R7fkEI3aDQUB85x+wOu4/NMCXTe0KaMKaR5/vQ8pidU
 wvrPq1gc4WfIL5oCjzm0QMFdDBfFXdqbZQnsfg89pLx9GOqzZl68K2Jd42fpMgwdK4SMCFunIzQ
 c2QdsZstwtEwyFmFP1WrjSKlmLBOep00s0zi98+beN4fVNkD2wwiF+YYiq/wWfcijAhcCFyKdgn
 zELNsjMj3jL6SkWFF4mDzWG2c6zX5P41zvMgQMg195Z2bwqj7X2MdglJ1jIi8t9Z3pQaDJyJOw0
 QUlDgEZt3TxQaAuJALr9rxJoVXJxJUklC5Cwutu7B9vevnbtJ/9/j2mTlV33e53yksQlscucw0a
 SuX/2OJcM5ahDHZB8aJ35uaWkirIzmjPxymyGYxf7pyxKl7s9P6lWYyQFA8RrCZBPtl9hX1dFq2
 ivasVBFksJggqzWyi8g==
X-Proofpoint-GUID: gK8xgYe4p7Ey-jmZJwVZErywOteyfWSY
X-Proofpoint-ORIG-GUID: gK8xgYe4p7Ey-jmZJwVZErywOteyfWSY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX4HGxTW4BeKHx
 POpidrbjNiB1OuCmc5ljGmk4QUMGOPtTqQps20GC61geqeb5xdBuWi3bnSwd3AQYkfm92jo6yT9
 5qc3jVd83HUd9qcmF8eqtm9rnQPF+OM=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b2666c4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=MVWAueR38zFJoML1kM8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The string detection sets the test brightness through
wled4_set_brightness(). On WLED5 that writes to unrelated registers and
the detection runs with whatever brightness has been programmed before.

Use the per-version callback. A WLED5 brightness write also only takes
effect once the module sync bit is toggled, which so far was done by
wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
so that every caller of the callback gets the new value.

The detection can run at probe and restores the brightness the driver
keeps, which is only read from the hardware afterwards. With the sync
toggle that would latch 0 and turn off a backlight left on by the
bootloader. Read the brightness before the WLED5 setup.

That brightness is still 0 when the module is off, and
wled5_set_brightness() raised any value below 0.1% to that limit, so the
module would be left lit and the backlight registered with that
brightness instead of the default one. Clamp only non-zero values, as
wled4_set_brightness() does.

Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/video/backlight/qcom-wled.c | 65 ++++++++++++++++++-------------------
 1 file changed, 32 insertions(+), 33 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index 6643ecc96576..a012ac2534a7 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -270,6 +270,24 @@ static int wled4_set_brightness(struct wled *wled, u16 brightness)
 	return 0;
 }
 
+static int wled5_mod_sync_toggle(struct wled *wled)
+{
+	int rc;
+	u8 val;
+
+	rc = regmap_update_bits(wled->regmap,
+				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				WLED5_SINK_REG_SYNC_MASK, 0);
+	if (rc < 0)
+		return rc;
+
+	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
+					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
+	return regmap_update_bits(wled->regmap,
+				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				  WLED5_SINK_REG_SYNC_MASK, val);
+}
+
 static int wled5_set_brightness(struct wled *wled, u16 brightness)
 {
 	int rc, offset;
@@ -277,7 +295,7 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 	__le16 v;
 
 	/* WLED5's lower limit is 0.1% */
-	if (brightness < low_limit)
+	if (brightness > 0 && brightness < low_limit)
 		brightness = low_limit;
 
 	v = cpu_to_le16(brightness & WLED5_SINK_REG_BRIGHT_MAX_15B);
@@ -288,7 +306,10 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 
 	rc = regmap_bulk_write(wled->regmap, wled->sink_addr + offset,
 			       &v, sizeof(v));
-	return rc;
+	if (rc < 0)
+		return rc;
+
+	return wled5_mod_sync_toggle(wled);
 }
 
 static int wled_read_brightness(struct wled *wled)
@@ -392,24 +413,6 @@ static int wled3_sync_toggle(struct wled *wled)
 	return rc;
 }
 
-static int wled5_mod_sync_toggle(struct wled *wled)
-{
-	int rc;
-	u8 val;
-
-	rc = regmap_update_bits(wled->regmap,
-				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				WLED5_SINK_REG_SYNC_MASK, 0);
-	if (rc < 0)
-		return rc;
-
-	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
-					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
-	return regmap_update_bits(wled->regmap,
-				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				  WLED5_SINK_REG_SYNC_MASK, val);
-}
-
 static int wled_ovp_fault_status(struct wled *wled, bool *fault_set)
 {
 	int rc;
@@ -495,17 +498,6 @@ static int wled_update_status(struct backlight_device *bl)
 				dev_err(wled->dev, "wled sync failed rc:%d\n", rc);
 				goto unlock_mutex;
 			}
-		} else {
-			/*
-			 * For WLED5 toggling the MOD_SYNC_BIT updates the
-			 * brightness
-			 */
-			rc = wled5_mod_sync_toggle(wled);
-			if (rc < 0) {
-				dev_err(wled->dev, "wled mod sync failed rc:%d\n",
-					rc);
-				goto unlock_mutex;
-			}
 		}
 	}
 
@@ -652,7 +644,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Set low brightness across all sinks */
-	rc = wled4_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
+	rc = wled->wled_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness for auto detection rc=%d\n",
 			rc);
@@ -792,7 +784,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Restore brightness */
-	rc = wled4_set_brightness(wled, wled->brightness);
+	rc = wled->wled_set_brightness(wled, wled->brightness);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness after auto detection rc=%d\n",
 			rc);
@@ -1783,6 +1775,13 @@ static int wled_probe(struct platform_device *pdev)
 		if (wled->cfg.cabc_sel)
 			wled->max_brightness = WLED5_SINK_REG_BRIGHT_MAX_12B;
 
+		/* The string detection in the setup restores this brightness */
+		rc = wled_read_brightness(wled);
+		if (rc < 0)
+			return rc;
+
+		wled->brightness = rc;
+
 		rc = wled5_setup(wled);
 		if (rc) {
 			dev_err(&pdev->dev, "wled5_setup failed\n");

-- 
2.47.3

