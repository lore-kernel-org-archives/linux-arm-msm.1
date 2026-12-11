Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998605;
	b=23dOfooqyHTi8SDiKpz1iPgjcSNEaGkYe8feBAbj0RoM50VrESj/ZN92uzfpr1vybBMF
	 ZSw7brvzYxqIZwd8CD7LerXtfB+f5hjAUGlxAHHc1z7X90VfzRwsSckJ71cbmJfC+adt4
	 wMHEBWxszqxChAH65hD1jD1PEhG1gxLr+Ps5wF2oyd+/XV2FGLPSqPg0OXrF//hwRBV9C
	 ms6hsM4peYi0XtmvHtxsX1FJFhHGXW83qI50QazGM/L4kuS/MCze7ED0paWXyKKkqfQcV
	 OTWikcKqDhmaG9NnPICWgLUHaItrLu56udOCAsr2xEOIv0RvFuh7dpsOVqvF9K0wGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
	b=zQnWQBekH2DCd07TroD2hQTaIu1R9NBtJvMSQIckB2hbZdtansBLPYE4ZTpnwrZcEsTb
	 vQ1AYvDubW7YXePgiMKriNpCKi6U7ZIaHMV8vKDWKKNHhjgMvb2YeiOYNZoN2M7yiv5LI
	 gG5ijG70/FBtn6zWGZzBdLL1I9Ls6GXZ7d+jzBG27qE19WHstfwT4I0AvCn9ybJxOgz1b
	 10M0ovT7+OHZJdmf0mWUDwEDp+BtPg718GMFDRCRu5RNju+Ye+WzE5rh394s28N2LTrk4
	 xku/JNNzIyVEUJNtDJV00sGGWoTO/tpKcNzfrdZfKH1FBIHnY+YQZzFDXHej8dKEaCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKSpkbWT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQtAHR5D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9D4606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKSpkbWT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQtAHR5D
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFqN3882434
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=; b=WKSpkbWTCUQ7K2gB
	k9wOojIabG32j3X+n9JAuywaZyKPKHaaSEjD2SON+mlYy6TqDWm22XkPo9XGmbwZ
	qfd48tfYVDI2Q8TnQd+rUXX3Z7mOloonildImlQG8V2E7i2nTciELX4lQjQCA/2A
	5HebtLxpkwjSyn2RYdBMRgwB/3l45vESvSFdtz7A8pKfqd9NhpWgzp7I9ozoZQvP
	OZPM8sGad6z/y9US4LAZviiQFLGxKEqFY0W9W9U2DEdcR+FTtpgshb1t6jbOxTFl
	TwBGwmWg+QfeAyl9zgLwLjSuX5EXIV87d246BoNEwyBcQ/eLEo96GC1Vdyw7FhZB
	ooOuUw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1mgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:44 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc4149b885so854111137.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998604; x=1797603404; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
        b=ZQtAHR5D7tG2i+TZCi55rHAo9Sp6XwXSA2eI0IHQnOyJear4tGkh/P+/MoSUTl+TEg
         Su+TzucWpRt6ruDw9IEAXgjXmP2Ns10I3vnl7II3yfdvFmGna2jdhWppqsxKFVnyPkmg
         l0i2kFWMZEIbFxa5UF8WISkogt2yGCTfFGbZX2e9H6cvrvEDe5XkOJxsOWG/M0w07Yna
         8KoY8TtDv9vRKruLMTqTUxUGPp7QtLi/VoCeT6WCS9KHIxv8/iz6IHm5b3mhhsxpp4a8
         wTU/1cOrhkSRdeYHU/Yk5NUIJU5Ma9tlbTm7Mrhzk9Y1qTYXvRKF9vLy5XL5UiQ4E+Nc
         BJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998604; x=1797603404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mmL5lkKqEf5JkyFrBkLbTk3+0XKJr2eeCsXj2ONcbM=;
        b=Eff46dePcEc4JI0kfr1kAVxyPKZpWOV5c2b0J3gcxWacYv1SAbUxlNGGdnamgXrqhv
         soYDp2jArXBYrRXo1zGBzgu8hlKlCNXgozABhM/NckChMwPdeuS16BoHz77wM33vgraH
         l6bv25HiRO3TlPhIG7+AC+btJgn54vymoNxhtlrwQFqRxUR+naL+Xuw6ioaEMEybxqh5
         UcipF7tAzvD786e1rAgUb5B3RiGl71QFxJEv1YDBXU6En3i/8y+0hhyh8Q1lFJV8cD6w
         Di6i8rX/Tkzlbl4j3zl1VvLwfoZuPcFeCy63R0FQL3OgS8k5xHfsj3wMm3VLzzmI7aTB
         0TrQ==
X-Forwarded-Encrypted: i=1; AL+hErFOhdQtgCcipquA/VloADWI6cgutdP0nH1nLt4RW3GGvBsBgGb32d7XjsZEAKA6T/1rYvbFgYJmX97jIEqs@vger.kernel.org
X-Gm-Message-State: AB4q+uHnmDTwNwv0hvqa3qPd/JTGrqfC9QsKKQn7Z/uePwjsHDXXe6gW
	mgk1LD+S1ZjiZHT6RtpsmTcACE3Szrx5qcrcfLHBqo7/rco2r9+vmNC7pyZw+TYcSJjVxVJ+MOl
	nmy3/sn4Pcpb2EIaVQnVd4QQizqvUwab4cYEO/MAzaFseam/kPfj6C0VjuOZUHIkykYRn
X-Gm-Gg: AZFdTZdpt1URqrHrFcJDC3GKQecC5WxzZEgQNUlRGgUaFiyjGRa5IfmkRO8hq57Rsib
	1Dxa8QTNtCsVx/Ngt2Nt/fmBxhF9Ng5waKKKyV/I2Al/8z7AwHYE4nMyXHGHXpNo4DO1vj/naZD
	Yv05KjY4M2mzvvpkHLqVOZCCSPRWuADVFpoQpmYT/0Z4pdFP2/XRNJloMnF2VDz6spVOOjW7zU9
	394L1nc0isHIDErJYp2G87XienNglQmW//tZEWQz1vNLVmx+KJgeiZL5Pagr18h4uyGQOSXk7vg
	OqOXmyeSQu3ttOjj+RgBBDN4ISrN9QqC2YNzaTwAg0S/KNonvkM1lN3wMcqWXvWgRG+AdqRJ0xL
	Tkzu+jV0WDtu4xeF2s/ARLbj4AS7plxi/hCsQV1BnbIQJBjAyFvZm56qJ2uRboy9sIVAP28zWUp
	9t5FRElCzbA/WoeGDVJPTqLMN6RKRFsWx59uDRVvGNMR/ecifeTsER6mIEFmDxZsXmQn49ceYXf
	XlqpFIRDVmRJ5XFGRrn5uv+oGsJRBKq2rUPskY=
X-Received: by 2002:a05:6102:578c:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db7343a0c9mr2117157137.37.1796998603567;
        Fri, 11 Dec 2026 06:16:43 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db7343a0c9mr2117141137.37.1796998603063;
        Fri, 11 Dec 2026 06:16:43 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:42 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:37 +0100
Subject: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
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
Message-Id: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: ZiaT5kwAima0dNzetd9_Sjay7LSKQLUy
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c05cc cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZWNgk8IprpU05pjxKp4A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4+I7rdn0t5NH
 X8zQQAeBj1wVQ6MkRpFAN7q2GQXMZ88R8fvOAicuKnOja4jBc7JdZ1z8F1jo9k3NaZvA3TwDVgE
 SuQjVQb9rG7ygQOqbCZMF1DRW4rDQWN6ddXzZLTbZjT3bRiNnUxWzHP++wJVVB1OkUzLXg5Z45P
 ivqkbjXFPpFPjskdPm/8F0OSqzVRaqC08hEQKAx+mY2DP4NaZV4RyS6MqRXOvqCiVvmySEW01wy
 4KyS0A/V1WdPj6oM/hzNskGqOrVhcSFmJsp20KCisgmDX+m0366xG4F9F/z0s6fzb2me7Tlpth+
 oktdbrewfs4D26uqB9WdPOioOK+Y1EwYv80jBDaNTb4i4/qvPxqD/JQeIwNlKuasrxC1r6tMbus
 OQqyTjl2BMboeMhkSu3fxXPcd2o2Lcyo4cgxq2cqlouXBenN0MCbueiplrHbCDOOytWv2SAsPu8
 ZjC7EdYW8Uq6EwDZmKw==
X-Proofpoint-ORIG-GUID: ZiaT5kwAima0dNzetd9_Sjay7LSKQLUy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXy3g/CjCOwXb1
 ysK9xsT4BavTuh3+cZOMWKCM28ch8GU9DCo+dc8Koef7gmuJ1IlyS3+K7Ok23N6bJdqBqHrOGUj
 OoO/C1obqgwLweSk5+mHxtSCy7VNj8k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. The error_i2c path
therefore has nothing left to undo and must not fall through the clk
disabling.

With CONFIG_PM=n there is no such cleanup, as
devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
on for the lifetime of the device, so the error path still has to disable
them itself.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a0428b9c3090481e8436 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+
+	/*
+	 * Runtime PM owns the clocks from here on and releases them from its
+	 * devres cleanup, unless runtime PM is not built in.
+	 */
+	if (IS_ENABLED(CONFIG_PM))
+		return ret;
+
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

