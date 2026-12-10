Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906029;
	b=d/xZ0LvFaCJ/31dwiQTItWMntG3q6H4Ae97yl0zoxJYbOXS2/T7z8ph6CLHwsKPetXdO
	 6pnbVImYBkmSHcQeAGUWTKEU51eMqjrC4nATbtz/VOlekCbjh4XkyLVOUW02q6KaB1dr0
	 jMrukUDzX8CRRTe3UQGfw6bGxT0+sLIv+S2HEQN84N5sa2t8viiroiM14T4iIC4cnZW3M
	 0aQslmeX2GT0TwEAPYpDo1QSw6WTtvv/Yyja/EndWdPgZrwJLUa3hYPIBtXdf0iRszYTT
	 iQNCkK8Gk3zkblikddVJ0QSA9d+uq7uyT7/7DK6mh9vj2SRoJgleyVLBhZ/cjPmrQNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
	b=TQD/dwir9MyVnHPa4eXJoIvGIqf9B/vRaXD+lD4R87FzFQmXcuCAD/6hsjzARViPM7Gd
	 dpoWAVghPb8oL1tazlb5wpy4JQe3FeexTDupuxrdoYTUv2NmUdng0A6LeAGWYiqcTmh1h
	 1Fyr5JW2dZsjdZy/ZrT2LqgmbRvOqkfYND4Lxm0bTC0v3n0Yf/Pv98j/j8t47F+93zfLu
	 bzD7Mm0vCdJ32fn9II2oX9X11DsIebzR8zNJaEZsQxppd8koQSpcu/UWtEzjw+pxwUttM
	 gwLC/HpOo2UibAMfuGsqHbaoBOTVaVd8iIep/v7+kBIRSYXQtOGnKjsf+fJcwIiijPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DavYUY4F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+UOrRvW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42583606A680
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42583606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DavYUY4F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+UOrRvW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9ODJv008736
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=; b=DavYUY4FSrQslKA1
	ttyVEC8gkp+02RoEkefB5GMXw51hQkooycHX5gqQx89NcXK1sMfkTMsUTCXNgl7c
	S3ixfhjm2cuugl2WMtqtQAB+gSseU3uFhHtNRaw+B3hsX6itcipCVRPPTBXXrZJS
	Z6c68kt0oxyRdrt61JKRl4dzpp3tXdu2eSypiB8Er7Q5jxFnD5CuaY+QPz0ow7Gt
	6bfxWV1fbLG6TPwaP3LD6qohB02Z3Cn9IJEp3iR6F5+DbQlF34VTu7HgpgfIHdm2
	/d03HDb737k0srnHPHoILDapsUukU8nhJOfEt2eakvy1+kcVKvtnUxHmDWbWbj8o
	EU1aMA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03jcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2c49c3d9so7832871cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906026; x=1797510826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
        b=j+UOrRvWHLFME9VbU58hv6YIf3SLnBm9BJkE6mgTKANOtP2RuXaBJIE5201zIdbF3s
         QKLTE/Yl60RP83aChkJBFiyBPQw0Qf3R549Kd2IcS14tPfCPVOsvOVq71/a7sjMV4V/v
         ZwK9voo3mNGHa3evaezs+lZ+MqjkotJ3h7FD/2yIuqSw0PuN5I4PiN2AQ2sWzg5vXExH
         hhJwNi/3mko1HcIV63n3a5Kf66MqIqlM8PBxIjkKuhg/+5NClzYFJRCP2XkoGPL9MeCm
         hwjmy+6HErmOVazIYA81l34AQtQN9cw6qlpFCTEH0EiRrwF3E4ImS9CevuD4+d3x8P1W
         9pPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906026; x=1797510826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZhnDRg3R0qerT2Rrfm98gnDSHNNsW0sjoI2JWud0Xbk=;
        b=pW51NxBtbiIwu1Mr+Ks8Jep6wa2vloTjLmCt2sF3aIA6AqAwUk4U3BO5KDWUDCjV3X
         xFpX/tFEFhIDSNS44Xg8b6sGKG+QDKiR2TZtLVbz2vElS5/RGoMscl78kwOodayBUpt9
         /TCcx0q0OEwg3WOwH+3pSDz9a/93CBoQu9xaKQSVLTBz4/ZMNM1OSLHp8Eri13RZKIgj
         VQFIIfBUlhpuM97lEBZhVZXOLK2NAE8WbawFo6CVbhCpxfFsLb+fSk9yYkTGYeIC237/
         wr3bzUPkJkYH56QLg8+LcOQ0CySy/nB19LRPfzpZB0Kt6iLGTGsEgHGvLupu6/eWt7Ot
         i/pQ==
X-Forwarded-Encrypted: i=1; AL+hErEr/XuSrmFJYh2ktbJyiYBPA/qXBnFee9WgVXvspnrpwtEaDazsRJzlhIrBZ3h2QeULDqHcXQZYzXVL4Q9C@vger.kernel.org
X-Gm-Message-State: APuU4Z9jKOlhc5pne5Uo9RlH+wzVM1o4bGtFnmu/Op7ee4/P2SCiSJs0
	/tuHGogHPRBWsD2HHrxIIrpoZ5qUjSGC6do6rEJfugCMDXykPbeKIF8U0GxQbwRiaUrySXTh8OH
	HUoJSIQrsp1N11EarbpM/im9zF+fzPzkpmOB4kEyxpyl3apf7PSaajPiLSUelK6K6GqJuSRFtB8
	u4v3A=
X-Gm-Gg: AZFdTZehP8McRhsD/jVolsIOjWfx0YRmYHqDOuicr9pJf4HEUbLHmlowYmRLS7V4+Hk
	yWcS4Ml7qq532xBIpZsXKcU1yqPVFcpV8f6rMzFHnjbzIeD8myscTptibXdwlTHMJaByKqZxa0E
	nLI/IbpanJ06wPHDEeRFFBDXiXYnxHdl8BfH7lmszjih8Q/bvKQEkt4DCT+PiQXKDj3VXc1wIH8
	DPQ8sKFYqMbIv/gk3vGhe2amLI5dXGnYDX0QW2TeaTk+m3Gwx+0dhepwlzEWMdGK9Gxq7frEQK5
	/hxS1C/+aQTysUk5+2iq62psLv+hFt0jdipLaJrlJtTpspdMihdmTF5+Kg1BD/QKwXcGiTeip5H
	J7NHhPtc7dLrrkb0uxebCZjHu6NAIi+0z3ThMUmW7gyWNP3s29aSOhTLXN5Tv24vlC7y3NED2Bc
	IdiNdXiuoTF4/hguf5FYm+Xoe3BbP9vNd8vJYKb0EojQgy3dOvuNOHlFZed/konI7x1eXeAB3fZ
	kXSpU3dl/qMRTgP2r0rCJuGF7MG
X-Received: by 2002:a05:622a:514e:b0:55b:e0b6:f2ac with SMTP id d75a77b69052e-55e7d916e66mr86161481cf.9.1796906026176;
        Thu, 10 Dec 2026 04:33:46 -0800 (PST)
X-Received: by 2002:a05:622a:514e:b0:55b:e0b6:f2ac with SMTP id d75a77b69052e-55e7d916e66mr86161031cf.9.1796906025631;
        Thu, 10 Dec 2026 04:33:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:41 +0100
Subject: [PATCH v9 1/7] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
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
Message-Id: <20261210-cci-imp-v9-1-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: qi8mH0yAi965uCs0DwuSXn-4PRXKI55B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX3EVLmlnPVNHd
 NxB2hVcEex2H8vtGZ416O+VK5HrwXA2Qvg7D84h9XRKsMYNFKSWI+pFMTBdUjFvkMZLXpHkZGF4
 EE6sxGxgqsklUqcpbqEeJy5xmsRlt0bsDRud6LruKuHwweAznCj72q4x6KsIjnhlhm2PDfFRPzp
 3NbWo1cVTuifgtCzJ0l+mFALVQ8XPO8X7OTLrywcvlDO/CtQCwpNNJYoakQsCYeMMhirY5fpiN1
 Om442/5/pttGLDGu/0AHBhctTdpQW9ue7wmdR8Z2CfB8hUFcqWJ1Qo4bTqkFczkVbfjhOP5fQeL
 3HIK2PW69FBp2degfM5ObiWmih/MTifyJZlMx6UDgt78GIm4ySURAexHZMileMpp16ysj2FP5gY
 XK9e6/72+DvPJJQQfCWbGEdEJIwkdBGgDnAjM6acwyDA2qTOS0lgb9LIpCs+k/WUShV1gOiOY7P
 4keNJfnN2mi/y8d2Hrg==
X-Proofpoint-ORIG-GUID: qi8mH0yAi965uCs0DwuSXn-4PRXKI55B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX9AEIT1UhSrab
 /J/IpxaYMQgEfdsFY0bLaFjYf7aSOBovJHPSznJrCAcCW2pTAKQn+d27SkXcq8BTqk1IUb9MdmI
 uHMdvd8wNnIWshZcvLt8hZTKysnh2Mc=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a9c2c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

Once devm_request_irq() has succeeded, cci_isr() can run until devres
releases the interrupt, which only happens after cci_probe() has
returned. The error unwind disables the CCI clocks before that, so an
interrupt landing in that window makes the handler access unclocked
registers.

The disable_irq() that used to cover this window was removed when the
probe error path and cci_remove() started relying on devres alone.

Release the interrupt in the unwind, before the clocks are disabled.

Fixes: f0285c286bca ("i2c: qcom-cci: Remove overcautious disable_irq() calls")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..5d12624f0aa279280422d3104299a483cef64ce8 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -779,12 +779,12 @@ static int cci_probe(struct platform_device *pdev)
 
 	ret = cci_reset(cci);
 	if (ret < 0)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_set_autosuspend_delay(dev, MSEC_PER_SEC);
 	ret = devm_pm_runtime_set_active_enabled(dev);
 	if (ret)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_use_autosuspend(dev);
 
@@ -805,6 +805,9 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+free_irq:
+	/* Keep the handler off the hardware once the clocks are gone */
+	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

