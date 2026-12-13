Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188271;
	b=Y1wPhtyW6OG8RBaERzJ1nCe2XbEmd1v0/QF7I6KsuxbJLHad6JFxtBvJe9IfM55xi/U+
	 PmPA5g21bduzY5dumklqI3AK3hl9A2OPpxtvH4ItVhttaeVvL+kgSjY3KoSIja/Qz7JOs
	 vUcfO7YS0oHcDDBsVwNqJRYCbHaSM/o1ck3N9nA9eLHQc/dJXFbDeNP9TZnQuDzIcaSbI
	 kL7WIZu2ImMLCnf14wl5KhxWqtjNqhBbu8FbjbqDdUOBD3GeuSYTWiYuztGZ8NMooFyf1
	 dF83R9ug6JrhAAcXlmP9xojfowiXJCfMOPJ2+hGi1XfM+Qhkz+F87iVWsSYj4QMQgcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WrU+CMZX3ICqJbj3RFKbyvumEY19dOH8PUrwllHFtuQ=;
	b=5KfT5imRF35xHQh8gC+BoOf5kRlRHFEB7d9rQLqvVQH1/yKfnxknmxGG899cfzbI2C0w
	 s+ebZZyFRXybGjwyZB+rxJB4kaTRyxlQKTHwki1uapAXDnJvUkPIXJc5DimVZ0z8L2opK
	 JwT994tQeHgmHmdbeQwZYtYlWbFdLb+98hEmaF3vYOAuwRsQjxjdAtbuYMPvuezSR8o3A
	 1Wfpa9EXubDDAmt/8pwgmvqBZFaLOIPZMupi6pbrBjrkN0Yt+1XLjJ0lXm/Pcy+Zz0sDU
	 kptOaW2o5f0XsjYvowFZrCORodJfZ2NyK6L8eN0w19GQ0uAXtXaSJy72mMm2dDvpZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Vos/tPqp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJ167PYP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0711606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vos/tPqp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJ167PYP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDE3RIF3105844
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:57:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=WrU+CMZX3ICqJbj3RFKbyv
	umEY19dOH8PUrwllHFtuQ=; b=Vos/tPqpeTT64+nQEi4KbX0/EsutI7lvFXCN+I
	cIYTjPj3/eP80Ks/g7qIjJehb5limYhRVVigXl8U8EL5S9MzG3fMEe/KAConOuD+
	/HVsa/g7mVrOdNUaPFwBHqFmlZbhFSQw5uDhcRTWMFXWW+jseFHOQHfdmC3MwaSS
	OeRIxXUDOwXKAwB25rNY4wFfY/hNO53wyyeBpX5KGndmkjRriTigIef1vxbkw/x6
	FMkRh5gkWTvC6ss9Z2l7C3fKJpdzInmrC2p+a6cXW+vvthmWZN17ba0w3Cw7ng05
	Pe+AWNdFOcWmnILE9/7gGbTYWNG2xyxZUbh8i8SAkiIComjg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnub9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:57:50 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d44e2cebso34413816d6.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797188269; x=1797793069; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WrU+CMZX3ICqJbj3RFKbyvumEY19dOH8PUrwllHFtuQ=;
        b=NJ167PYP9f6e2OkExXAvlKEfndLWvLkdvvejLOYGjKxkt5FFYqK9gzj2iT+1mYq7xx
         PtvPzY+kkCrxzM4jd7e+4ruKZVm2MQLy8XNe0GsaV/aRloqA8AdIlAR9mXp5dGkModRx
         sjUfZnXCSl3TGjkCuZcWmfrn2yHor3lsu027v2xbMfUdJsy0A5zPjcvPmZQX+2nyrUbl
         06Ps6CYySOHE84Ilao5W5pDsZjP/Vh7NT3r7YgkenR0IQYXdo8O2ptVhOA2mVkuK7U2N
         2kWmLyAzWKzIzp+4CzdChmUh/oLJfXfMyRrvzJ6Gd37DVgXjZs8u8VF4/wbdoeneQhCy
         AO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188269; x=1797793069;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WrU+CMZX3ICqJbj3RFKbyvumEY19dOH8PUrwllHFtuQ=;
        b=VhLv+zUOWkJrflmHoecDkTceYgSf3LzOGdQo+jOj8g8COopSvJEESoEXyQkw716ypt
         ey/7zhG81XOS/clZx9Bdgkr0AR2V5n36AJSkLyva8CYBgskiEjNbB70wy5Ci0t4Rr7TF
         4/0LmsC5N0T5Zr18WuJhD7CIrUl6RGTci4aUAg5Vfn7NaT7hpAzsbZp5zUblPlVSPCCY
         ik20JU7ldcep9c5jJpgZ/6zukE5sMczGw/9I82Teh7caR584MSbNRXpKmS1L5Q1Ul04o
         Fu17n+bHWA+ENNKkbz41dD4TmWZ3uGJ5/MAuBiiyorn/kjSwyC4vNdIX1s0Jiw9yPC+N
         dBsg==
X-Gm-Message-State: APuU4Z8yBi3OpTGXErAyNXI2QqyoJXOBPSwc1KgT2tEKRP3R9A8XHBTG
	dHpGEd55iDvQ59yolLUHthKGpsIv19Lm63Rjj+BTbtUeHLyoFVvnDiv5ZF0k1BS+zO/79H1eSIK
	woiEu3v1rTSoCujS8teaU68nf93PPFytrUQSFMs7NGcipzWAqoo0aFbTSlPtCWAESibXT/rVeI+
	PD
X-Gm-Gg: AZFdTZe5Kfh+66buOJPmhYERVz6ferw8eEsikan9Wn4fz7/CzC6tntyWHNC6r+Ovdhz
	TWp7vQHtoqEB4kF0yit2bsmdvSuQB/YHSoh6qBbcoE4Gze0nxj1RMWYcEhm2zHGvg5/nPG86V2D
	84z5+fz3TggtiFeSguFCzAnYnq3b5cs8IpXfYAWJjIrGVMNsKgimshznVReoQIRFsi2TImWpVQi
	TPEzIABU4SyCK/obXRTzFhK/+sig4RKCMf8p/aJLkSNmxBzfBdz4uqB6fNCf7gdxxEku69OOAgL
	dHoKnGg6bKiaaifylPrQkwgQ6y9EKJV3a4iA78yXrC0q5NwKeqchs7X96yEOeNZC1quVAu52l0x
	FbUg1rcNh3WqMuQAgyjU0JDT4o3Sr0VQQ2grCCe6DB2KizO6uxdE3ESLjb9f2UmGqvCWsoiBbjo
	Gv3hWzBhxxbAa7IJCJjFY5l0DDnGlebarGzB3avJQCOIoo0ClY7VbtfrFM0rYvhg==
X-Received: by 2002:ac8:5f95:0:b0:535:ed1:cdbb with SMTP id d75a77b69052e-55eab4d8190mr82250121cf.1.1797188269089;
        Sun, 13 Dec 2026 10:57:49 -0800 (PST)
X-Received: by 2002:ac8:5f95:0:b0:535:ed1:cdbb with SMTP id d75a77b69052e-55eab4d8190mr82249921cf.1.1797188268496;
        Sun, 13 Dec 2026 10:57:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd3302sm785123e87.62.2026.12.13.10.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:57:44 +0200
Subject: [PATCH] nvmem: qcom-spmi-sdam: register the size of the register
 space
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
Message-Id: <20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKfqHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3cLk/Fzd4pTEXN0k02RjYwvzNGMTc2MloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loAEieF2G0AAAA=
X-Change-ID: 20261213-qcom-sdam-b5c3387f3473
To: Srinivas Kandagatla <srini@kernel.org>,
        Sanman Pradhan <psanman@juniper.net>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1655;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/xNN0+70D5YwpDr7j/WsEZ/fkX9LGS11ULZkOxcubbg=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGse6qmjeprqKgkUojlT9Um66JsHQ2qdoj15iZTA5PszUP6Ok
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrHuqpAAoJEIs8ij4CKSjV2iAH/39Y
 bQTxDMToNVRzVAqdk7Hv8w6IwH/rfNNb9rbkHhFqMvJ4ehBFswa4pYuesLHjm/Za9FeDnYtgPvf
 EfEjQpNOwikB1s+vOZXUsUYug6e5728xQNfrzCXUtE67e0rLO8l2UkOi4zF5qw+n3U/roMVxHCy
 6SkAXVERY3OQ5MYNWg6TUjOFveAieeMRK4nh63mubRUltPjiFBjlUOgUwQ1ghHC863ioyqOsf9V
 UwdKvlSqCx0VyNA/tp8+OL17KtH+pZiVy64rObfE6pfk2JDCUE63vV6R9XuJssYgQN/XwQjWjVk
 drtzFuxpUebwRzkB4fiSqPYHwn6Ew5UzqcvW6Ak=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfX8ZDXtFljW3nQ
 jf6K/zQrdjYYHB7sX00W9wNruL9R+0kDEnFiidjkPrOhCbxDKaKVQiCgYJyI+mVCmJUHBWCfUGn
 EeJBAT2rc92S+FwNr9n4a4TNuIw4g7TAsLjMxFKzsiy9oJT7McR2RHvvcIru9wzpcaPGyjGBUe9
 P7SO+iS8WKOK8HGLH9jeziqc7AtUmn/YgfZO/3blJDN53J8KmtNIRosVusz9arGl+snQqgW8bX+
 VBFuyIdlKZx/6rcQmdElo/s466RKcR/oYCKpKD0Wg52fEGQU9JKTG9ljq8pOMpsTaSl4K4QBBEV
 QKWhu+w6zn6hBt/7UM50q7l9rotnfQCSlSEvHqLPfB5pAr0bGJs6K5ZPLcTcOvujkLMAGvWIE9I
 HkEZRkx6Vxb2XdfODIuvAXOvFYmeCbmSnb9lcFIhZ4Xv5iWThnglCR6uQ3tuOy/SiqKl2PRgzkz
 kPOqpnhjgoxhMByrukg==
X-Proofpoint-GUID: RLib6tF0qwfX-kC0536f0YRjZcSlOFiV
X-Proofpoint-ORIG-GUID: RLib6tF0qwfX-kC0536f0YRjZcSlOFiV
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1eeaae cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=5kmcKm3qpbHMYsPyn9oA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfX4M4sWOVPm3Lj
 zys0Vt1JKMyqoet+Q3lVIIYMonyvi35iv8G4rxUuS4uMLelDrAmexkTlXFy9JL0EZQOt32LKghc
 QJFviozT4z6RDogZSFcnwAYWFlfmJ7k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130074

The LEDs of RB3 Gen 2 don't probe anymore:

  qcom-spmi-lpg c440000.spmi:pmic@2:pwm: probe with driver qcom-spmi-lpg failed with error -34

The driver registers the size of the data area, but uses register offsets:
the data starts at 0x40, and the PBS trigger registers are at 0xe5 and 0xe6.
Since the NVMEM core checks accesses against the registered size, it rejects
the trigger registers and the last 0x40 bytes of the data area, unless they
happen to be below that size.

Register the size of the whole register space. sdam_is_valid() already
restricts accesses to the data area and the trigger registers.

Fixes: ae35ac13e1a5 ("nvmem: core: reject reads and writes beyond the device size")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/nvmem/qcom-spmi-sdam.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvmem/qcom-spmi-sdam.c b/drivers/nvmem/qcom-spmi-sdam.c
index 1199ce2474eb..1b89e944ca86 100644
--- a/drivers/nvmem/qcom-spmi-sdam.c
+++ b/drivers/nvmem/qcom-spmi-sdam.c
@@ -160,7 +160,7 @@ static int sdam_probe(struct platform_device *pdev)
 	sdam->sdam_config.owner = THIS_MODULE;
 	sdam->sdam_config.add_legacy_fixed_of_cells = true;
 	sdam->sdam_config.stride = 1;
-	sdam->sdam_config.size = sdam->size;
+	sdam->sdam_config.size = sdam_regmap_config.max_register + 1;
 	sdam->sdam_config.word_size = 1;
 	sdam->sdam_config.reg_read = sdam_read;
 	sdam->sdam_config.reg_write = sdam_write;

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-qcom-sdam-b5c3387f3473

Best regards,
--  
With best wishes
Dmitry

