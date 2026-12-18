Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588674;
	b=QomnjJq6E4B7NZNGlUCBeoVKpwmcZe5sLReDLeminfG0NDq+UodTgp1QSNmW1uljXK3m
	 m5eqfVzIitSjmARnymt5CsIvdsYAslnAn5nPZq+JmlZLqZDAtcdAIXCGMXuQwB2L6kJGh
	 zy0B5LV+lvV3/Q+ZD/3OgPeb/3qI1HAHtR2sqh6V2PX7ZlHq0jHSS4OmFWH3jUaXMBFZI
	 OncNzLnTcF5b5e6OXdA4xekZuPhgk0QrvWCvtBcML++VSgS7X5rCXXXdzvRTuluMAP/HZ
	 lw6tE/KPSIJ+3Bwo8u9p9PH5ep64SsCeFTf1N1mLtPEAh+0GbpeXgPfbOdrs6n2UUCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
	b=4d462WmacJ8924b3RY6+jWMKt34u08IYMDqu62LsC6r5ibiq7tb51p1SpjHwZlx9F+PP
	 7eG+A2g5pw+gW4WoKQtqBECmmcTcyQcCQdGYbi7GijJ0JP4HDS+fJI8QdIL2fMi8ZA5Xo
	 Y3XW4+b5oHMTEbtyjX1w/OIznvaqiGSJP6A5dLyBXmUHLtWoyXJd2yAOytssrZIXvdb3j
	 /lzgLFcqdcVqoGNATex2QiasEXZve1rFbua4ZhlEeFrInyJVdIRt8tXYrDRu3tvJj6v9q
	 bX0Ws361AwCk0/uoev/J7TMoaQz1LIn/ItLC0K3ZMgPaYZymsNvhudfkJzYoUvhQN5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B001E606A6A0
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B001E606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5vb2852272
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=; b=f0A0E+PZI2FaAO2q
	c8lEaE7ev/HorTRZTjxefm9cWjqEHp1RbA9ry2pfPzeqS6WVYHdXy5gM/bzoNe7W
	aGRtEfk/0oKW5INh/uu/YIB8+4xV5lpQ0P/gjKUd1t0McuXNV+Zit8OCg+QJkTUZ
	110ipKokyWKgjnA6h14wn5pwBRXZJeIU/voBuoNKE0fUf0nFSO9nU9hFfLq8Isjl
	BJ40xOZIJcHR7IW0P+aeBULSkqi5vd142WdOzwK9+1dRfeJDnCIwKr24PrgFLklP
	kEowZ52Fuk0PI3DKHorlIMDzo9xf65InW935lMYAKkvB0uzYXI0s5r6ui0u4Iv6o
	OrTrPw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8w6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so308477385a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588671; x=1798193471; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=kjKQFLZy5im5ENcNAtb5jf+tiPSHprzQtoSUc5/yaVqfD2vItZXEXIpr8vhFZMpsOv
         FScf3SouoqZru77i/rdxbcmmnX/Y75EtTR4w3JklDUb0cmF/WUUNbemdnI1eEzM1ju4a
         dcOQi5udvt0iGW6mFUWb4ILE4SjfSlXBXnmxLaHRwy73KaZMKbk5jZWxokBR/6P/CuAx
         +rptU5Jr6eURsMwGEefOaVp1aNzMXi3rOPSlxY4kXrMUbaXADbbbcQwTSpgwKdSkd/aa
         YgxuTV3VHkAMMo0ZLSVAdYhDPeKxWnfI3mN9lbpEdilTJwJdhmnvS6JDAtv5q4+O8dpU
         JgUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588671; x=1798193471;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=mAbPspKAwesVurZOjO8bhk0bTbc2grNKzF/SR9k7xFBIgxdG51VNC1EdIAV1w+Urz7
         Gdcnc1lKmepph6OkFJKn8Hv8cimXHsFjOTWJt558rokEXILUjaEXurVnq5hanIi3LZQv
         5pac+3FiIrnrNsd9AWEFsoMXKgeWAENVtpbSWSNQx+ueiDsLSMVB7ry6939/n9owFr2i
         LIgqwjN4etx1K4fik8dIv190yM4Gpjc8wbljkG1wa1eSvlipe6lL+1NljiwbBlzLBln5
         aHvMEcPnThlfZpBBhWWI/mSOgn7mtB32/d0cOSqZFbpo8N7gl2zL+q6Y+rBZumiPBAr5
         qKKQ==
X-Forwarded-Encrypted: i=1; AL+hErHL9qXvQSk8RpQ0UadBCuYxrwN5sBRzdN5KNV3bNtw4omuu5Vc2/iFhXPd8dtDVIwufHYtuYH5rJq1I3d6e@vger.kernel.org
X-Gm-Message-State: AB4q+uE8MRAklqCsg/1DVIkM05j3tU7jFiy/EZYpA7BTALaoFGXjq3wK
	7Tnaz7UAj1iD8ZkgyMZKIz2UMLYaFDGvczkmfjLWVrsAMbEzekXLcVMo1criZGDavKqd+hpETB1
	d5wKIU4yocjKLCem9RkaBHTDxzjt3mtQVCFk5Jw9FFAMtxjdkvDKqALmV8dorjgNzWFZ2
X-Gm-Gg: AZFdTZeyX2daMFg6RZtHpizr/I7UbYE/v43JHgdms4hHPiSKjZHYPSh21NJcc6xE6TC
	XrBM3fXG8Sm0uJCIGTT3Jb7DoZE4UsNZLnrRTHNwyFCkYG/SE+F6U/fmuzHyX7PT3SYcxLM56cv
	H3m0T0z9Vt2loJUQyzH+DXdMuKSGcutk3RG24tIZLMmwYs7U0gWrb6onj0NOcaIfeCYWzaP3bir
	GdopjgUS2JIDBsPsLyLq98oY1MaZ9x04lse5jZOQ3YkgfEI9sHzEQTSOvjqPMAV3qFNK6/jEOxr
	9iX0xlWKAv8HqmHBOlF5kKKvDaTqSGzIRis51ygCwLsrco1tMt9MwPQOMgDspE0k7B7l3qnUK9J
	Xdt9Imj5dOuVsmVuWFHOgjHOt12WjT1dVIJ4/OlTIq/LRVylM+hB4PclUmAHQ4rrMhO3lQpeV93
	L541H9PdgViqu39uKr6KAlBMK+uNvCll5R3Kt09F2NSdTkXIxACIBRlyUZwC4PiSQUgkMeaNeHb
	tbj0YbYAuG4gDPpb2H12UbDELNaW7iFOFB/NSQ=
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636645685a.59.1797588671094;
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636642985a.59.1797588670530;
        Fri, 18 Dec 2026 02:11:10 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:06 +0100
Subject: [PATCH v10 3/9] i2c: qcom-cci: Do not disable the clocks twice on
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
Message-Id: <20261218-cci-imp-v10-3-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: Vhih_V4wWVUaDh6Wi4IcIcYmcINsNKaW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzAig/JU3eSg3
 TaEH0LkdgLG0BK63gT+nEfwAv2TlwsWatNDtRwiTlb1e2fHWBOG+cKYZXadxXTBY6Ly2z1YQXbn
 nYTFAMqefdiYFXxBOmuq7inolxkF7aw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX1pXPnw00gLgK
 b9Oeu+AulqeWiZMhk6YZzF8ZzuVUxK1ltOeiZJ+P9BXlQPFwEtz2ZKkX6NVH6C47XCxc1z9eAUz
 +sV/hiNi7YVSsv5XojAr3FJzEZO3LVb7QhLobhLc33S7l0ixvJjwwWmHPYF+ESQtcI8xYjgffY9
 AC3TsUh3WUBj1E/idjykOeBDOWUCZFst9+1yhnpCXDmlveccc90TRO3ivBfdeNsYmbBdFlJUuQ7
 nqbd+WCBZM6NYMfaZhHjEq+4MJsKBAkD9pit84Lz2rgrWwjtX9nvOy6aCHktof9JcjfsNZcxJkQ
 T+MrQDJCTcDVSGO1vw8t8vtmjsfztq5U7JegiTyDOqoJ1F7L1neZjCM13u7S7Fw88WDs7cQi3xD
 HMnzbSTj2EBwQFZIfaroxCR8Keg1ZXMAw/sFgCetiW7s9H0yS0hUdi9lPLo/RELE6cEi9EYmkAN
 Tvab/5Ex86gloqjCD6Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2506bf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Vhih_V4wWVUaDh6Wi4IcIcYmcINsNKaW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. An error unwind that
runs after that point has nothing left to undo and must not disable them
again.

Only call cci_disable_clocks() while runtime PM has not taken over yet.
pm_runtime_enabled() covers both the error paths taken before
devm_pm_runtime_set_active_enabled() has succeeded and a CONFIG_PM=n
build, where devm_pm_runtime_set_active_enabled() is a no-op stub, no
devres cleanup runs and the clocks stay on for the lifetime of the
device.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 8e1b669cae6458f93b8a4512823a6325e3d01c94..ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -809,7 +809,12 @@ static int cci_probe(struct platform_device *pdev)
 	/* Keep the handler off the hardware once the clocks are gone */
 	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
-	cci_disable_clocks(cci);
+	/*
+	 * Once runtime PM is enabled it owns the clocks and its devres cleanup
+	 * suspends the device, which disables them.
+	 */
+	if (!pm_runtime_enabled(dev))
+		cci_disable_clocks(cci);
 
 	return ret;
 }

-- 
2.34.1

