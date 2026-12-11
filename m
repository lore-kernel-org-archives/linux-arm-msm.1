Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970903;
	b=1hHN+yIIDgFnQYX8LF2MaD5iwUwEkNW4+AMWdQxfRd2rHa0tY+yu4ZTL0n+Gbb7RNZLK
	 fTVQ84zMnJI+iQqItqXrTV4MDcgAsbmE4SndX7/F44wsOaE7dojp2Dy4oT1oTOg3K86BB
	 GF08uktRDkkcjti0dCVkl3YY4Z6UZ8bADYnbGGDC+2N9MQsW0ApjKyNSSmHjj8ivuCZwW
	 zvtmAYQT+LojAmuDRId1bejfDMPypnt5oru1NHf+OJ8ZzkfaDGrMBHfzQPrKzU47XD1cw
	 SH5+2lDl7EiugfDX4uBLeai2SDgNtDSA21vSelVbDEYFvpCNdYf70qQ7Z8i225Q2pLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
	b=1UU/lmSHZGoApGE4FJg5VBHx3q8IlRd8tNskGy3rpwmVnWv/NPRdQY37N2y8FmzWNTQV
	 /RSzkh50VInUPxNTehCegs9i+Fu413MXmXIVIms3pmuq17NwIpDSdZTqRaVaNZzqhCgTi
	 zPrRiLThZTTpmWlk7I2bTOBXRvD5CUGIhAv36Ie8MU5X4+UiYwaeSBWTtqIdoKigmFKCS
	 Intn3K2fxui+xDVCdp6JjDAkBTawIi+VhyqLVLkNEpdmARx0bXJiRlDOuDY1KrovUlj8B
	 SEYjCmTIuI1DeSE5xQszUdGlMyyAoHJqzRYPS/pfd0qnxuDySEqHTwplw/jGZPsjLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A158606A691
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A158606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uao82576751
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=; b=lMh+gqXruu/Z5fgf
	Hr97PYfdkL5iOhLmYsnNX154qfJXi2cxOVzZtxAORMUBKP1v0Oyf4cDRtqZyiIn6
	Pb4lxSWmiiFrEEk2bzY4M6qeUYf/wl/9AZ2uyFGH3tFOyHH398gcq7LyObUUvQNu
	qC6ih/PQS3IRJxx2GwUSlXV/31GnQxHIYDADxNVR81eOUjuTXmrnYl6rM2eD70NB
	9y/Kenn//FpG+VdpZJ8h+fvKJo9RiHaBiXHbtXS93f01aP52aWJUximXp5kqZ6HI
	r28LQxlKj4TNBZiVPquJwpE3tjkUlGMezKpklQchNLmIv7lIo0mJLXkh+obOLurx
	QlGPzg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hthru5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso476773a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970901; x=1797575701; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=YA8zwMUEJMOY+mVubBkZmCkDctvQgE4EdRAH8nHQthwwdPkMxqp+Cw7yMqERNNkzd/
         JjGYDbhFuGYeBoMMm6q0kLxF4H1qoYrGIWg6SlIiRHO8DrLY0IuB79Ma/jlz0UKWZYYV
         hO3gA8bj3EM1UIWhVbOWJb/t0HXwsqlVaKnxd2/nO3p9+pa6M25/b+N9CDJkqiXTo+9D
         rPpaSHlQ4YybKZVQdT/m30Z1PHOEhBw5ox5V5mpphfmi1/wvHheGyRyrncuQEhms1srb
         enXHHZ/NW9HmUIiaUDJe67JH8I0+duqm4GDP04Opboy7fT6wGkd/Z2+xNoUsOa4uEAMw
         bs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970901; x=1797575701;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=FbdjgcibLaRFX+04o42Ao9fYS4qAU5YhjCPqs6MdsjMjr4AEDQdINiZCVThcT/SKzD
         d+gV8d4vsEjVFAfYSCNeNp8pgciUJQVQChKNs88wtHbUF0QOhElVDC4KyQ556j5ohwp+
         xzba1T3hpigxYjHIi/bHj2WiX0zyLt3aU0GdoS6gRYTxtwC3oHP6lT+uEswLBCplhuzz
         rW5m44ybClG68WZ7jGL/oXeztKkrn9r1AhftTYGO3ctz3oismkXOhU1CLDw0JXrTmBkQ
         98llshhKYWew8I6k16DuY7yhE9lR6ecM8gPYz2vKsPtVmT9BWQdXWRNrxehyhhzSrcWS
         H7xA==
X-Gm-Message-State: AB4q+uEMHUnKJ5vhLAbVim2AubyWa0XdEzvcFIYfLvt4VJuL88U40+Md
	eikuHA4xq2PdPAHKDWvkN8lETZET9wU4Yg6/bppzwu5FOS3vCdM0sIvRn2MxXgC5ktKKokGfLEE
	wwzO2G5pBJBXyNtTG+7nStOux7ZHRHCLXFxnu3qCY2Emf9QlxJ/YlwVcZ4LuxVVsIaN52
X-Gm-Gg: AZFdTZcG3ZY1Y4Nyf1ana96bPTxuzolAJ9QsUTyvbsUWQ+TiHyRL8DVam0tZlz4rxFy
	3Ciu/seSXe2fLmcBZSZHwgzLK3VbbM8E99IYyXIQl3YLwA9iGDuKGRorScW/eydPouXtFl6+I/4
	OgOq3FIMoVBHE/PvvXvtWkPqaj7vym5bBpto3AqTUBDLTp8nseIu9rBCyoH+Uv6P7n2twom8AOp
	5bhjMxduYceACNlZ/Zv/R1omqRmQL1nOnLRV16uZVWydYnIvb+zPddXvLdXKhM/FOz1xf8ZuYXS
	0HKy8FwgvJV88VQ/Ofee6HRF6IhxclcCDhqMKZRFU6mdlkayuE4b4X/XPGoJuPWMrO43S0+JH5a
	Vg0dRlPWz+HJ/JdyV9aG0f5jsNB+JnC0Xdb41GLdFpQUDnf0VA4T98qkJhDi/hz5n9DHQTC9z3y
	pPAStvUDdky2/pQc9XSgCeZL7C
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355218a91.15.1796970901009;
        Thu, 10 Dec 2026 22:35:01 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355191a91.15.1796970900372;
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:49 -0800
Subject: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=812;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ROITpTafPVHHbnZl/ZU8n8MBbCqvEl2f1M0bY2CJGqk=;
 b=qvIF0XGHgd+pAVfyxI3EjbhbHPX7h16ary87cZbk2MYVHI0CdaeE1Wge1qAWmNxyWcPbWVLfj
 V7UbDlYVY+FAsvZP9nu4ZmQcE/5KHiUQxsAh7b2oqxSyX5/Kx3WIhwT
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfXyG8beXzyBvuI
 CU03Ip2b36wvqvOILQC+yFOA1ubqZ8pLU6UO1I5KMUbCMw/ajfK5RNWgGQukwUYLaLv8NSqnxK3
 wwRosmJLkfuKvM8ZilVxYyGTenN+FjtS5zkLRBiCf8uNUEn221i6E+QIt4OULhlTn1JGZfC+ubC
 XkXczSgLJ9nJGgdlf8ZzsHLtktOLhTj6U6drTj+FkxLaxWpN5v7KwRJj9LMalODUAIwr/wPFKc1
 rcfq67i2bySxsskXl48ru8fNlWbOaGMgbZLkSfpJLH7EabrkCtVSVqXWPB62zwq0mImwp+3T5I+
 wryXIdIj3HFEWsvNJZfae8KbaWfdmNB6c6GJ6fcl8xvyXzUtGtiZcX/ILaE36TIM3R5AbpmM/qB
 uWTGaZBQxPI8J5rLNiYgzFpns6UwwwUdRe49VawSy4oW3XeKN0bP5FfCuq8cC48BYRAvtNgKLcA
 N1MoAgJpu9bCMpFRRdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX7hpR87AFRfd6
 dYBuG1lQPHYvIbCTR++hSnGLBS3eR5ubNfRmlny1hl5pMFD44wbPe5Qm/9V0b6SKKndclVOMTij
 qgU18BoW7qckvXLRhGX7wm9NrzriwCE=
X-Proofpoint-ORIG-GUID: -wDtuAQL_7WJ8rmbWnnvsFl07iSwU_lv
X-Proofpoint-GUID: -wDtuAQL_7WJ8rmbWnnvsFl07iSwU_lv
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b9996 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 109b32dd4227..8cfc9a304471 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1512,6 +1512,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

