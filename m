Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562788;
	b=XODq5snBD2EkLYWb8h7WvWemfASAT0/iGT8QEc8DatC7Lf476b6nyRg4wzsjKVf6T+Z5
	 DOQHvXYwNW0lRanNo4GEOSUNZbPbe/Evndp4JJmRtWcVEhSsS4og3+qs5Qu5cBtHa3o6Z
	 qjSF0d+eVxIunTe3zAlIxT95L2drt8fsSVvMv16na9zcjp1iEGzTUsIIHiB8EM/aeBHT/
	 ar/AJJvfvf9WIz0Vcrbvp3ewWzp9PeDqUdzo0oA6MeTreCO8huvowMK69pyvGJOulAKOR
	 6sW80IbJ6yo5yI3CrhrbCWhjC8Z4xmQFtyROxxlES9+kjAFvGOmKoObEOtye/AKRloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1EKu+CiahgHmOjHg/ge1T55dRqqhOGiZypHu+RolOHQ=;
	b=sJCz+qfWT+O/f7csyp30Yrg18qZtAUJ3/kkMRvEJooneRFOqybEoQIoxpfPYoc/pjGg3
	 cRxrnBZnSAh7AIz2XQpC42A9ctYqRKadMrkSj5cn5DLf2qHG5h2Mc9uz6RiogdBBZtGiF
	 wLFGHE+BH1N92m3/HkICOlTSfJVh4SVweFTcFXS7NRY7XtfgapcQbV2QkoZv3oKbUXa23
	 ttf5lwpAYSHB9Uf733ewJ85VEx5coHBhIMyBXGvMFTkwNYySqldQO1MRbJQKOmN79xX5o
	 pFATwRrMAhEPEWzfzM0bJeI0YODucdNvVU0jY7U9CuOopmSMLd/WEKsd0oc6dY9VE4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9AV4mHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yln+npqJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7CA606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9AV4mHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yln+npqJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNtpSJ4083822
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1EKu+CiahgHmOjHg/ge1T5
	5dRqqhOGiZypHu+RolOHQ=; b=S9AV4mHzbAo7P4ff02wIYKSJ0Qnyld3qUlQWUQ
	XqdrhlLYuCAEGS4rZxuNN3QMQsH6nlLHHbbkrzuci4fnk+XKuDw+aebR1oRhbbX3
	XQQNsmx4tbFAveRuDs3jOWMBJtDUPS+x0HwXoOX/K3fncI3qsmjzuF3eozY5YMd+
	QfcgqZLd8jcoBrz2Eug1Fk5NEBBNHgdmuA+t7LQ5Nb6od4P3l21q3cvh26g40E2l
	t7+jxYf1qi3nflfQvWCesIauFVvH7bubfqaVpJDsAyvvZf1ngeLauGD5jovfmqwT
	Kz4n0S4teBIn0GvZaqBb+ZHCiwgbeNu6ect42oqFvPTieO9w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hsfxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so318863985a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562786; x=1798167586; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1EKu+CiahgHmOjHg/ge1T55dRqqhOGiZypHu+RolOHQ=;
        b=Yln+npqJEdTaP52stkSDK+CFR49HpGbs2siRjn4OE28PLAM6yE8awyIuV25lVxaO7f
         DQsDZndp3nPcrty96PK/nCdR0E07pjMOAfYmePAhybZmd3VSkCdroMdZqpa1ccg8+wrr
         l6cAQ5bnPR2VN9Uf6TepYiPFhiTY+NsmRkbUNqcnwqp8xVL4rz/1sPlhFnItLkAyOrfN
         jmQ8dGnUHhm6YmTfeXBdccw5iL+AAQ/xUHtLXulkAJwx55TlaIrxZZEArCPCRmuMczjl
         IM+I2OZ726OdAqhFNeHMiE446A7+qpI9K86SwLAkWeJv+X5ilzmIjgMyawFW/wJAHBt1
         wFpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562786; x=1798167586;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1EKu+CiahgHmOjHg/ge1T55dRqqhOGiZypHu+RolOHQ=;
        b=Gt/4YhEP6QGnnr/RLMSDkx86hVYctnliTjenYChmQ9hqUUJ8AbUod+ue9oqFQ/6qB9
         /0OhJhIHFF8bzwgQVTnnNqM4MYGgs7zSw84fsZlLT+fhKdRMZUxltCSR3DilIG0EE5zU
         Qjuv6kGr2lbf5iPJPnzSTqSyQ8sLTrEp5EpkkWJ4YVY0twfr9sqjaPwNJ9OqY2UOHQg6
         aUMCR4fhJvSnnLQxomCjs6IVkFO++BC5Qjr3DtLikfuMFSG6Ea2vDbBhcDj05k4Wzdkv
         2MbXWZpAIVj5rod+OrlQas9dY210WLpnYM2SZy6TQ507umOFgy8RV1lPtb0VqHOq3MSg
         hV8Q==
X-Gm-Message-State: AB4q+uHlaLNvChUmYZR+a0HE8njj/80Wcq+ZqTFTySWy5KwC+LMIopqz
	uL4cuvDm9Y0feq2qHgcTKuwe6BU6/2GK4sJmewAT1xzAGn02hm3KFM9UNKAufx9XSBeL0z9IUHG
	/IbMrlztFgSFymr933cU7xIdxU1rqNLR5jEgE/uHfGNOYTfkDRswDsdvBFRr1VlkWEXvq
X-Gm-Gg: AZFdTZcoXETFvHuGMnZSB4UQpP/2dVdGzyusr45BZ4pLlAGR/ShVZS5avwLf4CxQPz2
	uuQKAY+BxO3dBYoi2inrnTwuQkVXqwtzkQ0jtYKpsGonoe5xglrqRZkbAB245vHZdBh936vdb0O
	MzsIcNnJaEsKzNXOM8yA9QibDHsSD+9OqayfLBzirgXNxF9jvR0+2UxvBA2wrWCOTNKkrL+CSWB
	Ce6YaOL+YVnM+63cgFUFxyRRi1bAfvkQS3CXrbdSSiTFCV1e/Uj8+2qS1UnjReXH3YAM4WJEfip
	uzNJufkjJFLPT/EqlDt07H3YaMOgH0DqCq0mxxmJmwotDg+CBhrU8vadHdeczYqRC0+BTYMB6mD
	jgbAGr1VG5UKs+eLNAl3J/gonQlS5OXoSfcC829t4iLwaHTzFIA5vaifM5gr6MTy+3xMDXfY/r2
	2XzdQSacNTB20VPbVtauZiH0685BHu59oGKqS4mKAaV8ScKcFVdjMSy+kY/s8DauIxkPUaCxAG
X-Received: by 2002:a05:620a:2414:10b0:94d:1827:bf88 with SMTP id af79cd13be357-94f123e2931mr554773485a.36.1797562785862;
        Thu, 17 Dec 2026 18:59:45 -0800 (PST)
X-Received: by 2002:a05:620a:2414:10b0:94d:1827:bf88 with SMTP id af79cd13be357-94f123e2931mr554771685a.36.1797562785371;
        Thu, 17 Dec 2026 18:59:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad58csm488508e87.38.2026.12.17.18.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:59:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] clk: qcom: fix the 3.072 MHz I2S clock on MSM8916 and
 MSM8939
Date: Fri, 18 Dec 2026 04:59:35 +0200
Message-Id: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJehJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3bTMCt3c4lwLS0Mz3UyjYt3EZPNUY5NUQxODJBMloK6ColSgErC
 J0bEQfnFpUlZqcgnIGKXaWgAOGZXHcwAAAA==
X-Change-ID: 20261218-fix-msm8916-i2s-ac7e34e140b4
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1041;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xpkXTnFZl7SCHaUdTifY/A2hzb/SOQCgYgCb3FjkUi8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJKGbV+7sZx42jFdOYFvHLy8/ZP0bnGuXuYLHq
 gHFxrjmzyeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayShmwAKCRCLPIo+Aiko
 1b/vB/4yBK1I6nmhe1mzByBWqlhxOC1OTS6mLLoIcw4NXtXbaCvChqWbT7a09XDxpCA01PEZauK
 Ex16uYZEyUZ4jWgYGUl4OAaj4O3zBud19Y2sWzcx4T7WUxg5v9LSU6YY9z+HnG0D1VB9AzaootW
 vJ+BTcN85pJLDvObY5rW+pkcI4LRlj5g/IlIsIMCpGEn0i+BJN77g/mJU84jby2Q7wJ0rqB2MdF
 dtxSnlSaw7EMoM+AkRgLtfusMpBMh4xTO5fYSIZNAWho0vmZZYBLJ6+NJqH5c3LADcPKD8PSNvZ
 exN1qsAkOEy3055JiAnGwPwlrjfbFZ9LDYaYiWjDCnzEWOpE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24a1a2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Cacaa7NJUTYDPR0PNg0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: Ryu8UGgAj-YZpHkDJeNO039I8r1oKA90
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX17RrTwkR6Ks+
 fxWRLvCuS5KQqRfvwT3dw1cLFm144TsbI12kGqZpz7eoDAjFIEoRy2N4e+t4dbv505pfLaaaRWE
 GBPm3luBM/Sm2f5naMmyK2JFGXlCEglG9+mIfECskfJNacJOy1sMxKkOem2XnCqO80Y/ODRik3+
 +eJRb6kRT5IDD5SomiQOEYhbpB2sPhJpGFF4LwXbRI68TRiHeVjGA1KmZTHTqhovQcTILdARNYK
 /9u1vHFDjjdBJdv7U6MmJcxXXfr6DVP9cyAVWuae1djO+h7oHWXCPQSiO/1uKRAZ9nTW5iBR0lf
 B4jre+qkpoKMq6OFb4kyp7+b5+5fahJHTgRSPXhZt1aCKVFmrPtNmfy3gdNzKL8Eu5B4Blw/aZp
 aqFkoGiR2xqdkbzBBYTr3V99CJ0ZbWn6ioXHdxENPLHcgzECkkBI9KEiNIijZ9Bi2Lti0m/HJ2c
 Tz8UpFvaH0ZAnn/Q7og==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX608LP9BHP5XD
 hJ5bbO84setwHAyxYgyV1OuATHu28e7hku6bYYehdQoevtlykXVNqeKiafVicw+UOC96WF1M6OO
 WxRZ8HNZsOWA4Ab9aAhgTICQ5fjcanI=
X-Proofpoint-GUID: Ryu8UGgAj-YZpHkDJeNO039I8r1oKA90
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

The frequency tables of the I2S bit clocks on MSM8916 and MSM8939 ask for
3.072 MHz with M/N = 4/5. That is too close to 1 for the MND counter:
there is no suitable D, and the clock runs at 2.304 MHz. On DB410c,
32-bit streams play and record at 36 kHz instead of 48 kHz, and 96 kHz
streams play over HDMI at 72 kHz.

Use M/N = 4/25 without the pre-divider instead, which gives the right
rate.

The MSM8916 fix was tested on DB410c. MSM8939 has the same table and
gets the same change, but I have no board to test it on.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      clk: qcom: gcc-msm8916: fix the 3.072 MHz I2S clock
      clk: qcom: gcc-msm8939: fix the 3.072 MHz I2S clock

 drivers/clk/qcom/gcc-msm8916.c | 2 +-
 drivers/clk/qcom/gcc-msm8939.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-fix-msm8916-i2s-ac7e34e140b4

Best regards,
--  
With best wishes
Dmitry

