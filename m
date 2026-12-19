Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678718;
	b=d5l76iSk7wZgUdNSWLRfXqVMgSF270YlL1KclkTAMmXW9eHiq/gHQiwHHxuCNi3KUMUn
	 +UrLQDTRLi3P9XiHq0GRGDqjG8bkmA7i7+eMPNc4tUBJV2RMAZ+eF++069e7euzr27ZAg
	 2cJng8JLVFpgt/cyE/aoiWr37/tpnajKnne4C/+YB24Xb6MdpW76gX9vF8UUfhLM2Atw3
	 C40hN3ZqZb6QQCb8e5gPRQuVK1i/j//otJAPQYdquT2my2Ar+nZyw1QF6elizNc38MiGi
	 abHLhRG4s6z5B+NqA67c1H6jK/pgtr1lrgZ1ac1NKyuYfwa+XVT5Qo6MrVXFBS4rUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VesUSolqUK7dmKTwFuEuwz9D8j+c2lq2MGxE/C3y/+M=;
	b=a2KbF4vIj7CIlBaEQA2ES82Ix/CdJsHpfsUZaHmpr1PwIJ0yD/SOVhADOlZh/hbvmK1P
	 s6NwMdE9lwYzJUe8D3GYKMesqUBIn8/miXPpZgb+SbfPqlzl8YoZuDCA1nBvdb3jD6gln
	 3zvBaYkif2VFUvHCM2SaBTUnsrXFgFmTz/Y4XJRdNDA2KB7vz4ZJeuHjnBoCZw3WjPc9n
	 bp5a37e3akWcM2h/+kz6k/jyzXaTU9OgL9wubTmK4E76fqi9+Oi22RneYmsDoqN/vDqUJ
	 BnRp8CrPqefDTLErkso96a6HNuzxHSX7XIWoN52tzZn8nhABXPVQD5Enb097dMjVtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LNy2cAcc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjFBfR2d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A168606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A168606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LNy2cAcc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjFBfR2d
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u9Tb955050
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:11:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VesUSolqUK7dmKTwFuEuwz
	9D8j+c2lq2MGxE/C3y/+M=; b=LNy2cAcc7pphg3e42gNaHn0k74oFcVXNTJYCoo
	6CbxB7gcUDVc23MbrudLOQrXw2olnu4R+YrN4UfcQEbYrs+x8IxTPD+0x8bGlUDW
	+jwOG1xBK+86V7KvMi1lQ7gFer8kAwF9JpTPyBVYEqFeyvBdgbwTQeSz7QVan3xg
	LUG/vLbmT2cybT+XpHF3LBQRBfM7uYjGS5K9R7HtZBaWGuTKfO+Ukvfg7FxyqODD
	MQJ/B/crkNGGnh5/m+mdqHr9p0FkI0/F1rqiJBA4ujMDBPGcOgcE6sqFnC8524V1
	ObhPhT306pylPjtJgHMuKqKbFt0nZ48pQn7u4g0iwLZYmdNQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrw39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:11:56 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212d968d19so51523696d6.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678714; x=1798283514; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VesUSolqUK7dmKTwFuEuwz9D8j+c2lq2MGxE/C3y/+M=;
        b=GjFBfR2d/9J8fKkWQWjAxfvaeI9Ra3zwQZPaQzcUAVjtTcvgPKbr0apYNYK83zEsm7
         nApXpPVUjf6RgZTqSfpkgF+ysyDeyAXJKz6sYp5JyCqYl87LStKa5sP6ZQWYJpEhIoIz
         THNf4aZpRBjj9j4x7zF5TIQNU0lyCStSt/er460EPFwfGHEbwQTwN6KkGN5KDfSAnjsk
         E0JanOFfUN9G3h7J1jV02Tz//bJLKfKZ5HlxvtLzIqpucUH+ygXprOlhFxD+bXZ3q8eo
         6+i3piVWzad5sAU/ir3M2ysIryzviqpGv2St0UvWI1BEcXnsNUBcs9jOCeJrnds7WY+M
         GItw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678714; x=1798283514;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VesUSolqUK7dmKTwFuEuwz9D8j+c2lq2MGxE/C3y/+M=;
        b=MXcqWyidrWBQwf93x5lmltg+bTNqlcw9cIEyC4HUTAoobhrUnHL6Ee3d4P9lw54pLv
         Jlxa+0qZ8rs1RTr1q97ZSsBZkvPEuszEYWOLRWTtAyCFZ4qfgl0zSYvLDxdzVaHTZ9fm
         Lth+mp0a6NEqV5Vxq5Sf9RsJ061fSftD9p9ViRUw6tnCbWTlSNCQilE5eyIZmYvxiyRb
         VvHGnLbOgDdCeOaCIrF/lX18QDXxNuhZsXWPwrFt3d1gxea/YmHJZxdJMgYQlyEgbzs2
         l+ykls+9ZM4JYsJJ7yIlCQs1Xi0IwxFz0ilb2XU1Cn7dw1QKw9K1SY1q9J6n2/KhxAeF
         dJ2Q==
X-Gm-Message-State: AB4q+uEOYdYhk8EwkWMNTquvkMnBnvIH7mQudRvXHZ86wvx9cwg3E4m8
	ML471MD5afOgXeI0MQSlCRRmSKtlVHWHxRcKjTL621yZPopWzOFluaIzKICi2NonUs1XL2f2l31
	u6PNyzfx7diGI+jTne4Xpl3ZPJR0aFpRk3d/o/X+eMSh6zgr8JlpYnN+HqBjHRSzgRvjD
X-Gm-Gg: AZFdTZcIKurdhBCESkitVikXtC2WP//7XA3lIQL8YVHenlhAWD9kHLPwYY8E8Rk0NI3
	LEZN/PjDOmLkG3hAezM02wRfui73/HEX+H+Kuqm6yvRKn3GoMELyVDoeIKUPKtUx7IER5FWPQaQ
	BE2UP0wRcudzLzEqskYA6fYW1OqhGAdF7o6IcHKMqx79VY8UapcF/x3JwFqEFxFfxok7PShbX5u
	gvfyjz2Rq9nTnJcRfyMaO6k820GopyOVE4qzbbBOfUL6hRalV9N89/zmfB6Ekw0qE9O781xz+qS
	wUJGKsAmDQjHIi3k3exA4t4sQ5ABJ9Znjl1LT4+5qe+7VlG2krPLX9SjEfsP0XNVJWMdI12qBZm
	Am854G5ngZphNhjcFG3Pd+ghgVrS/4HJy12tGPNYlrsZzbKAhRDp2onrxL+HscXA0jDHJM4c3pA
	MjLDMhAsNjnSPnIhLzgaqXHQTqRdEukxvRBagDa6TXPACKADh6vlDgqGXcNUPHJ0zy4JMPIdAW
X-Received: by 2002:a05:6214:3101:b0:924:4b7f:d9cc with SMTP id 6a1803df08f44-9246eb9efe5mr21418646d6.21.1797678714570;
        Sat, 19 Dec 2026 03:11:54 -0800 (PST)
X-Received: by 2002:a05:6214:3101:b0:924:4b7f:d9cc with SMTP id 6a1803df08f44-9246eb9efe5mr21418366d6.21.1797678714128;
        Sat, 19 Dec 2026 03:11:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a5b6sm317158e87.73.2026.12.19.03.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:11:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:11:46 +0200
Subject: [PATCH v3] regulator: qcom-lcdb: limit short-circuit restarts to
 ten per second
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
Message-Id: <20261219-lcdb-short-circuit-v3-1-68dfec635d6e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHFmJmsC/yXMQQqDQAxA0atI1g3olIrjVaSLTsxoRFSSsRTEu
 3dsl2/x/wHGKmzQFgcov8VkXTLutwJofC0Do/TZ4EpXV67yOFMf0MZVE5Io7ZIwxuCaOjQP8h5
 yuClH+fym3fNv28PElK4TnOcXkvygc3YAAAA=
X-Change-ID: 20261219-lcdb-short-circuit-ffb286b85c99
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zBYYjuFBMlYzZtlqskKI5o1MaGt+JZAE1G+M0CnXHRY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmZyPlsehYVb6LVcsPOVpIxy9KxfJwMg5Rki9
 vJEYwNVt7KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmcgAKCRCLPIo+Aiko
 1VA0CACLk3Eu2IugJUnQ/+9T3cL8Gb3qKLZ77C1x7kiEKUDVEtpjLmlHDoak4cjMgdHNGvBkHPN
 aad7FthjqIvoQ7it8cCqEWDVNd/QYt2x/vfvf9d9p8iDXKV+eDG4182MBr+gDUMPECMD0POZXLd
 v7LIcMi0KuvlxHPfTwJHju9DkH1VKknbiunBNIqPRoc0QBvokOj082C7rJ1OyPXIhkhgxC+eLDF
 2nxmyu4EPBrJu+gK9k9pm2EELN9vH95uSBNcTsoZESUlFwAiArDabkgrwbMrSy2eA00ucJp8G81
 8uiXSz6mbWmZoBshyVkRITHd/1vXZLl43BMwWi5k/MllNksU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: V99DaEpF7R_UQcN007XDulPGORkjm8sp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX8LC66Io272Er
 2A4tXUNKS4Q3KejmrSFk5TLtWRtGD6nbOk+1AOiRAxye8UbsIrDOCvHCg+e6rSZxdlQXP7Syca7
 BQhTNRZA7DDXX8cY5BAe9AdhFMNDrmo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX9TzlLhl9Z1/1
 f9DvWM+C5sOnbhc3ZHi/3Gk3eDLy9XOEmnG12UskRgKQILwRBhrIJUwO0dyiIOwNWrDkVRlv5wp
 gf+5DdJRK/FTddd+L6jBWWMvvEFSczJzR8GgRjqzWPdW+Yug5ybcj9MzW4XFbO/gGtkmsnFAB1P
 o3CS/5xnAFkamaU1VK8l5P2uoteFEw25LwQd5rXQh7heDQ+/bc5UrkPHHv5Qvcgyqx+R3X4nj1L
 3bqosAbFgrUzPEE4Kz8PAiA5oW0mpJMYclPh+kkow8zchhdOWd69fJWTTjn8JWm6DmiyKQfdItC
 Sf8awmRJuKSomRVztaaDmVl5WLSHt6l5DErz9oGuoJ8sfnQx4eJ6Yt+cTfdoBJuI3AhMseTevJ8
 fxjuvcksx34PtGkHadsASHRGnrQ0dMW4wDxVSFm7AjNUfWFM8N7SZ7yJViVk/mh4/8J+hp8T4HC
 E0wWTvwdfeJRrCmNsuA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b26667c cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=UVjZIggBxWk5ew_BLvQA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: V99DaEpF7R_UQcN007XDulPGORkjm8sp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Posted separately from the SM8150 HDK display card series (Mark)
- Start the short-circuit window at the first fault after boot too (Sashiko)
- Link to the previous version (2/7 of the SM8150 HDK display card v3):
  https://patch.msgid.link/20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com
---
 drivers/regulator/qcom-lcdb-regulator.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f8a3687da07e 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -354,16 +354,17 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	qcom_lcdb_module_disable(lcdb);
 
-	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
+	if (!lcdb->sc_count ||
+	    ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261219-lcdb-short-circuit-ffb286b85c99

Best regards,
--  
With best wishes
Dmitry

