Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562792;
	b=nFMKSAOpW8S3GwrWFE3uAjfksH6zezLZ2NNyU80Qp8Z0VxZtw+BR04KbpEhqmN0df3W7
	 +iK7EvvKFS8tOGXnq7meUG32f1Vdh6vew0Y6x5vlGjGrXGR2LSkBn5I16bifsvg0GQMIl
	 NN4qpJVIEo3wgSXAhZvRAiD9dvehdbJN6jmkVSLdTE9M0Ip1qI7O1qlAoV7Pl1zGrnEMi
	 9/zuAexkpf/eBjMXDplVMTSxRt1TEec5aChIOMuUoNAMboIBEuAhyPG0Xw4zF6rE7gw9d
	 PqhSkgL2KkqmrJEvlhLNEcLzTa/PirGy0HQgIQ51u9kDkWHU/FBWPPG5zAgbHwoxwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=;
	b=uYV0LV+fYH3R5WKpQbXl9z/eHei5/3dMUfdLSA/69+NLQrq6Dcjr5hX7StKgFWmRLgRl
	 pbKDPCB0T1tRJEhHL0CeaBFDBeraQ8g4A1TSt1Vh7QtFz2FVeSq0iQyQ5AV6v+ut5VpiC
	 XuIfLMOfsBygM79D6BwdGv8OGkROtrV1jYSJ4TfVfME3TXloD/i50BHe+VB5KRRYN39GY
	 Gl2tzn1+jHXEOarKwnrtFwFqLuoZcIcQTMKAdml6AvAxMV3ka8cyURon6ay6K6sTXcPQh
	 Wm//zk7neJjhTEAX2rTHczvL4YCVHVNzv1on/faMwjo9oqU880xZZPLMkbrJum6m5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=niFUKW+B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="B2AReIZ/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6281606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6281606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=niFUKW+B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2AReIZ/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNuDoM2730071
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=; b=niFUKW+BfEvas/p4
	ffT8of1NBSWumOCaQoJxEJB09n3hu2Owoyh8RMMGgFCOT6lE8sHKKo0D6Ob5ZWPX
	kzY1YUAsAjaDS6b5M85JYVgUjWcPP5Pr01ipRNrca51NxRaWrtl5Bbgx0KxL8s+w
	UqEA+YawUZN5pLc711FrPkqprctAcUSSlrE7Ufq7Rl2X37znBTyuyMNX0W7i2Nte
	TJ3F84tkDKDU7ObE4ANCf33Idp5yfdTTf6RmPhu1Qti/GZeKMgfEWQ2I5tQB/zoA
	pZA1blW8zaHk91uoefIxx6Ep3AKA0NXFhPVPed7C/8KEQmUyk0clc9/TI0fRONc9
	An6xzA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tktb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso237616785a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562790; x=1798167590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=;
        b=B2AReIZ/OHSzGC4IdWBxWX+ZAofGWLU84o+ouRQgGoeYYf84FJeVj+pDQAYLlszLl/
         iq1v3XXoZ0mY4rHK/1WPUSR8blttlZw1PWMZU4Oi23it4OpQdyietrBMkMnhiJuNJuxP
         yKpokL3rhnRax4o9RyM2wat+rPS4t3gPfi/xyQgDZDmOF+6kKkDtgTD2b4q1ftTDYRqE
         g78xpCIaBzZ84gV/4QMAVeW3m7PrJht+40F87BUFnFoS9A/ilfhM9WE+Ojq4JRsf8QfL
         7Buyky5tgTTAvsk+kubrlw//yzB8pftO3XVVopr9LiY1jevC3yg/1urw7IdQULMjZHRh
         RbSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562790; x=1798167590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlWW5HqsPoQOD2EEquC78yZL3yvDtR/w2gtlA8jK8qE=;
        b=jPWmPA/p5+2bIxqq3Ogz4d8SYpIc8PszlMZ3GNA5f/1LdcEc2PfzkRMX6Ci0v/OxUZ
         p+GUYdOnDZYiG6QAwPolwksY3zC00ZfoSS9qJ0S0cO/8i9W3br9HEdJfOmSzZ22YIXxQ
         OqNO5F1TvFRcg2vvYf3gjkFx/G/FBEMRjMOeu76a8cQDaCaPLO5lgClXgZcg4QDpzJEU
         pbHf9IKxHD3r0IaOpzQUCBTyJ1d+PVssreMs74witm2FVoXUds4yNgFgcbzSEJN1ngj3
         6UmEWOtW1xgF5nrmbyR/OQXMGZIUNFQbTiOZeqUoPD91QRUBjsfj56uIyyPlDkRYzeCI
         Lzgg==
X-Gm-Message-State: AB4q+uFa+tBBihkiSqhsY7RweS8dwaKaI9jkFqqW45zHN4OJcZy53b7T
	UIPn0owxIn8o2Jpaf0COuK1a/BTsPFmliT02U4pIkAXnkWFp90mFBgReipR63TEDi4bvFUkWBHI
	Ygq/9SIj/6Fxcwwan4y8OeemXnaw3q5+lTGHbK1HBb+y2cGDkip4q72nkk7zC8srsJ0qY
X-Gm-Gg: AZFdTZeyXFz0G7P4+BP1m75mRoFoMNXyMesHGe/QCrpLMsaK/cOGcNJ7QJvpEQ0VKCW
	lmnc7R7Ry9vC5gvh05PJi+hKmM9k+yvhEKMedTZQ0ZBIbrisGYrvb9AsAT/iUHQm/Mbz9Hi9m3q
	DI3WFLNm9HOfKMs6bj5KFlrMRv1y3XWXiO2Fmgak6mmR22NRY2lJrMlEntrMdj0EvcgL8OYhlTM
	X+zYKhwS0Gyj7lN1OIf8RNFo3+Ajatf/j29RKvIXMXfc4mJUc53sESDPQMtRe3Vv4eax26qK0Rg
	i/B5t98/kpYlTUsYY6dINDJSNExuN8uIP2qjqKvkch+AFvjVtrznRFAIN+4ILz1kzivu7WK9GXw
	oygbaRa5Cs8XZxArRipE2xNVsP7W4UUL3+Ydz7VbJVKF7TZONNRqEgak+vzQDRqogmIQNtnrwUf
	6q/y5PQ+GoU4zT67tzoMQkVgdLZ4d1U/ZM07FWqTwDHo4SBjS0VUrZjPfpJpLdkipIJC8wXVjw
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr549131385a.71.1797562789873;
        Thu, 17 Dec 2026 18:59:49 -0800 (PST)
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr549128785a.71.1797562789357;
        Thu, 17 Dec 2026 18:59:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad58csm488508e87.38.2026.12.17.18.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:59:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 04:59:36 +0200
Subject: [PATCH 1/2] clk: qcom: gcc-msm8916: fix the 3.072 MHz I2S clock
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
Message-Id: <20261218-fix-msm8916-i2s-v1-1-7bdff80d3d1a@oss.qualcomm.com>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
In-Reply-To: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1166;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3XyR1Qziq9hqBLCG+FbSEczXGQeruFzbLu4/r3PuiC8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJKGdACQHrqudnhxUMmlOS9S0RT9mJpuLY7vqK
 DTm0lTNtuqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayShnQAKCRCLPIo+Aiko
 1TjqB/4l+zJn4oKoAYnKB7JmsIH4F7ijxlaL/39oHrDmgPVCAmtUvSAZZYndu6pNcrz7HGIE3j5
 e+9vw1Xfeb8GTeRj9+6LUD7Iu9MAeJPQ3tWjfRKvXMZYURu58DtwURWur+zbviaOYHsEd2jHXaM
 p16PUf9abafh1QvWuDb9cHlLjogY2iZnINugCSpWgGb4oOhWF8NWW/N3Pu/YPEefrNHBV92DK61
 sWI/rd8/qsMuFXLUKIS8snvslrHDDGSbdIOy97eBFEyVzKPID43HJCX3dq1H5tB6yyZPbkBwKlE
 6lpQzri4G2k3A2rlljrUTXdac+GNc9otlto2rsRZhesOhyLI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: tEsyHzDN3PDdnvvJF1KFn6WROFFh0KIZ
X-Proofpoint-GUID: tEsyHzDN3PDdnvvJF1KFn6WROFFh0KIZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX+ETdDzTslREy
 WQQKbiIZ+4va0Ksz8XfWWzkNv5IjYezOOcsdvnnV8VMKEa++AbDCA1SPeLkLXinPG9rhOIUtrJO
 kqi80MqxhaVnEs5hqRBAfDeAKjoK3ghFNr5n8dJUQHkyL5xuu51zOQTX9Q3u/3AKk4ckc/nAs7m
 dknCp7OAtMq3QLJMx3OajY9R/k4GuP4jId465n2Nqebn4k/zTK4NuxZP+aFf2sAs3kQ+qzrUGHz
 7fMiNfTjEAntqAFjG0xB1fQCsHtI+3RWuSdps3qzgI2c9g0jsd3aMR6VL0tbIGC8QKiQIE358Yc
 utKWG67eoeTe+w70Xf5iuoqjDSc3pBiJZnq5GFMyILmFwPBM5QwEK1DSdNDfobKsTXr6jH/rtAH
 YYWD7H6SVS5Iktcrc/2AJ+PficSVES6YUUoGTX3rD/Y/0FrWSve4CPdmXBbdNuxV6qftuPoV8KW
 LHT6q2sZYimXjw5YRjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXwNlbs70qy4ek
 OZgXdkZ6PQOnbSBVpSl2VZ3o1t8tux53u1Jzrb0eV3GNFYMd8nX5nRWn6vJv9tFS0kYpFtq4Yxr
 YlNMSAhzx0BcknM0GvMZ7o7e03NdF80=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24a1a7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ympXCexwDZBpjxN8P8UA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180011

DB410c plays and records 32-bit streams at 36 kHz instead of 48 kHz, and
plays 96 kHz streams over HDMI at 72 kHz.

Both need a bit clock of 3.072 MHz, for which the table has M/N = 4/5.
That is too close to 1 for the MND counter: there is no suitable D, and
the clock runs at 2.304 MHz.

Use M/N = 4/25 without the pre-divider, which gives the same rate.

Fixes: 66d76e92d34c ("clk: qcom: msm8916: Fix i2s clk rates required for mclk")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8916.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8916.c b/drivers/clk/qcom/gcc-msm8916.c
index e91406e6f527..5b3a14db8c43 100644
--- a/drivers/clk/qcom/gcc-msm8916.c
+++ b/drivers/clk/qcom/gcc-msm8916.c
@@ -1321,7 +1321,7 @@ static const struct freq_tbl ftbl_gcc_ultaudio_lpaif_i2s_clk[] = {
 	F(2304000, P_XO, 5, 3, 5),
 	F(2400000, P_XO, 8, 0, 0),
 	F(2822400, P_GPLL1, 16, 1, 20),
-	F(3072000, P_XO, 5, 4, 5),
+	F(3072000, P_XO, 1, 4, 25),
 	F(4096000, P_GPLL1, 9, 2, 49),
 	F(4800000, P_XO, 4, 0, 0),
 	F(5644800, P_GPLL1, 16, 1, 10),

-- 
2.47.3

