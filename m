Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185336;
	b=jNroKDD9blGyARnmw9GaUS7mrVdM5PN9ULmgu9ZBTe7S+RtL2hmvZmB2KNY8PAMeqPof
	 LTrddJpDzVD5m0kgVnxumsKvN3wy5aVCj1vK8ZcT1347BtyMr500pxa1ZsSz8qDx4UhiR
	 QFyPk9gT8u8Qpq1YdWnE9BPc18e4xqwtpnHYVBCVjdvhQdUlus5FsqSWqm3ZAehcHdsOx
	 vCWJ23cWkKO/juXt27GsMr2OldADV1VnFgs2EkQbJjonG8KUZrnQvipYa7N/TEIhuNPzf
	 FVw6NLTHTKvhTZwgJhjlDkyBchst9acFT9ovq+7lxEyZl56m91Yzp+TxP61ke3E90Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
	b=vk/nwNwOHxgH22X9Thjk1ShW/SXw2JikieILzAA5Bwyb5iBPCHBa2cOBVR1IQIJks/Rd
	 G1C6Ud+xddgat2qdrCQYG1nn2g2zARAzf9YcpbjoIxIApiiV6AWoFOsLJD5GFDW3hoEJC
	 993GZdkAtyNeZ2qwzfHGxlqggf6HXMsvZ3I7xshY3e04hg0RPdaQaM/csGX0L2Y4fUsYI
	 8bAQM6YcirNTfJGqVCuuuCizsynio6evQ7cE27Q8C2S1GI3YTPiD+7BhwwJ6aH5XIKrue
	 FTSadbevXwYjcU2YrF7ZzzdY6K/eOTdKyg2w1EEU+3yi04mzrzfjgxiMWoygJjeRjAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E33D606A684
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E33D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6JMws2676637
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=; b=k4+0vZRPVbagrPWd
	aRQac9y/kJGKbinLZyYf66q7a9r7InqkGcs3HeKmvRs4GqtExQQRhvTI33O491vS
	aMRgxOxeuzRyh8XJS3/gYNPkJeHzgbL0cP+5v80c2n0reviGcGBAWtHg3zkjwYDh
	hmomFOODzw3neoNfb1as6trr1x2OBo2xAeho9sCcavLjK0FxuZL0SsV7mu9ncnTW
	1N2LWwgz56Q6PXjlYSKJK9SEePFwzR3+Q5yjkbSRN9Djql2fgUEL327vaJKbtxyd
	jkaL6eq4dKddSSIJpTLiK5KTSllmxxaIp9oXxYq3wNRtFIbjMaxJJ1fG+wg71L09
	yPKJIQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46r6br-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so9223014c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185335; x=1798790135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=JThbH6BDWOnp+nb5a3uRHOpb67I7FNK9P7XnvFs0Ru6v5cDQzGyNxM2GSFqEk/pC4W
         8z21ihFeVnRTWdRv+g0kQr8xsBgV1Q+99W234tiLvciyfNF0K43zt6ucw7GhItctg588
         BzgTY7RgE7xZoAbTDa/VxIZvk7NcVSj1TnACJQAgT0Ag+oY2Ar154Aoq0NwJQYDTu7Yg
         Wd0R+tSXDw9z4vh5RZIwSA3NRzBl4br/GZoJLnT0ERe6+CI7lO+cSuwXFK/8OVfVs9fR
         CBNqMNRgLtalebE/yYh1gJCqV0BUW7fVgGTVHsbrU61xn099k3IVHKPkiVd2BBHnyxh9
         QvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185335; x=1798790135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=cCNP+ZWJ9XvBJm3vbFxyPufhxM0jSqAOqKuAOnikk7bk+w8FmyBGHnJ/r/sKEaCUom
         cWdwUTaT4SQ2mI4FHzC90beaUFNbnJ/qoSLQt8Uxe7r1T6uW5vKVZv2FPwjVbFrcLsZ8
         v2xmcy/rzq1ZmUSCSVcUZU4oOM/LUT25JhPhxWXDzGSdQGF2nRnfcCdt/kNfALz/46p8
         woUSHpPBE8z07m+zhSnFEAlGns9pIZeIEGIxNQDTmjbwRM5NoEeNJhY8Tw5GS/HqTWqx
         zOGY8Ou4JJvxOm8Z/7cQc+jrNGF/RWWugWwmsMZ+FGfCPgQy20Y0Fdv1RNR4yZQTsg9z
         dH0A==
X-Gm-Message-State: AB4q+uHfBRDoGYIYB8fWj5/s0AlWW0MNUrqau42KixZGpnUdLziibkEH
	O0CKwYdTNDNJL7W1mC9by2QJoII9S3bANUkIu7o9PjgnQ4kF0oMar86WhlMfLDwJkNjogwGWM5q
	r+90hn9fhHLiYHpxuS1qlrfXkN9eeMCFBODBiuwz7sy0E8I+38faS6Ej4j5nKR0v2jIpc
X-Gm-Gg: AZFdTZdr6G7CfGKSdF+pH9ba2Vb1EW09j1a7FFgwzvFswRW9KGIjqLVj8jGtkzPh65q
	PtG7LkrpuACCepvXdjZVf6/w1jMrVOdzwPSD7SMMLGZB01DfC3la3S/v358F35fN16Trfxb/u+8
	9jhItsZOjLSVmS6Bhx6rGVY/02RoXbYM2oFWa1JD5/OW2mIy0NUMuDgUQYNBNjA8iqZlv+Xbduu
	RtyvxKZ/Ew5/yztz+l5NPgLg+UQNS8XCMsAYySaNQxgpYlut/LQn1Eb98oG61c6kuS0/tQ8pf+I
	aJgK+4J6vnCiOKHR4TdItsEEMrnX9imwLip+UM4pUqcY0diutyasTS485IvU/zUZclqWqN0z42c
	xvcmWILFODqvqpsJIlttVzD+I95rtqhw/FDPB1W6XktQtfCkafac9u42lgIFDAZm61HD0maTqlx
	if9IzuUPD649M2VfkYOyBC8MrExig5x5ioEpfC
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061459c88.32.1798185334832;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061448c88.32.1798185334363;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:27 -0800
Subject: [PATCH v6 2/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-2-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=873;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=O+nMddb/NhOCBBbKQFUZVuMXNSY6SJLOeOy4bnhXYZk=;
 b=qoOS5peL2KJqdMQZ9ZFQBJfwxfLKEk3iLr6Y0iHkAVeLB5s/xmAlPVz7Ou58NVTtlNAoQcKb9
 56vfGN+KOkdBOvpsJ/jbf0NsjCXQyXlgY4OmvLzCgQwU242jaS56pRz
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfXxaNxoKGiK8MS
 89TM84uU2HieCRNGYKwWfsc3M2SwtRHyN6sXtQodqrvqDdCGP7EQsUim6SmmZCCbwN8IDSLmXPW
 JpxK6TVPf3/94axB3PZyVBYRRxEFVKI=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e2177 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: 9MqzlA3mfqBPm9AtUMDjLAbgeijFqkBD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfXxCp1+5B/L8yA
 pT/WzPpLA9qiR95aaRFju8hdkDfyDtTy3Dyr3svHVUznT5niMmWEpBfVXy6C1EieA+EmBMZ5WPK
 EnqILkL7nrA2mayzgJjgnhBpYj1Jgjb55oJsWHAw9mqfRXu281OVDlazPoq7rjkGR52K/x+4qMC
 +hOTWpqNWgCADMksjx3OSvZYhGGJtYVTrGN6eVPyF34y2Q4LyXNuevt2OGjpKTCcjLjrO9bf381
 t1kDhI+bCzzi9egbsIQ5DD26fYbk2LTS4Rt6ErFlqBgFwHgIJpLEPRKPPZ4uidgn2YDhRgVy4k4
 FB3D3r3wu8HzlXE6mGcdK1oh7+aJfaKpWRLqTIAOSSoij0kChdT6gArOfRm8F/ZSyBj0q8Kz5Vh
 nl1JN8Nn7Iv+NeH82dfX2YWUrqzq5hmMQC2AHRWCR7ll+qZ5SUamyt7ZB5TSo7YqkakQ0rjHJnH
 Wsx2Su16ihKOJhd5srw==
X-Proofpoint-ORIG-GUID: 9MqzlA3mfqBPm9AtUMDjLAbgeijFqkBD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250031

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 653391c6f893..9cfac8c1a120 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1273,6 +1273,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

