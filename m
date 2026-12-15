Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330301;
	b=V3oIr0YgQcwCCY9gBFlMl8EfX1matFURGiXI+bnDNyn0EIwyNCuVIA5gvZs2Hhoa3mvj
	 H3Rqv02de8mFmrd7JJSU4awPtERQ5V+mMf2VcpKYndI0CoHoKpVZ8j2DCG1qFalMeJSkt
	 ov07o+ItGKPX4tBdfN8vEQ8jAXtzBip0oOwMEPfOVeFg4DvR2QMysP4ySPRTUMlVAqNzk
	 pwcx5yk8TTQgUfyjJkbfr70LT4B8kI9ifEdY7HSyLp1RVVtYRvayGefwNh1+Ff7fHvN5N
	 jjVqn8kqQgjTVyyL31otg42VKEUZzEGhz8spAmoF6O+Dxguv8FVCT4Mu3krTaQnoaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
	b=wlqXxFMdNMcFaNX7Ty0zc648mnJyAzxiVjXV5NkJYIJEJ4QHV7Bzoo525VF2qAib/bnQ
	 lQmoLdXaBolvPqglKj2xhD3HA08thCzlteTS0x5tkgqfzOrwaR8HrQUUZM9x1zDeC/nFG
	 kCP08bqFpyX+alKWKEpxRQNvZx2iXjtZTu7zRNWXf1OKAXElzGqmCnTeQsjg9C4xqStuE
	 1PreOkJQUZKtZHh0nUZCodPIDLIaLJy62/x/Ka+czSxJonPImWe+BV6k0e4JFRHRXSvkk
	 O4scnfVOIASS1ZrRTBnt65JRiHRZg9gWWullIDrnPSEhmjtxpvFiMJcW79GYxeIv4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTfkqxAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d99SMMn8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2341F606A687
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2341F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTfkqxAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d99SMMn8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9KYnS2932270
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=; b=lTfkqxAuoMeWqaTn
	mX92TKFthjvnHKHYTcyr8DKRgqLi25GWdg3+OiIG2Qe8Yxy5XOY8EtZTCeo+dmRL
	FOd475CF9Q8kuWdVrSewiSE4wMHlyVSpOYoSlNVsQA08rUXLoKC/gODMB2/slhsg
	UUodexbMtb6mEAEVPyX6AGsNbYidw/dwc8gZ+wbm3ZRPTa3UOZdBI/viphtG6GqJ
	jK0Ows5lpxAkqOs+UIQj+fE30o7khfIdM17DbyxkWqHMmfUJWKyuB47XTf59Fofq
	vWPr5Xv70d/wiNG/oVl6q/W9N7aenJT+FEUK0ad7v6S7k8DuuglHAlCPZ/KheVuN
	AKBlNg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51pxg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so140920985a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330298; x=1797935098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
        b=d99SMMn8YdzSP0rYnL1Vm8LGRfGN0j78jLRrGTMKsYOryWr6T++lfGyXcH9OqF/IKT
         oeIvddYciE2YsM55l4tYFeJXqKbYiH/iZMtlfcHhsBfevgP5W5XigZIKazbqg5QhCn8x
         ut2BST0t2pgUM312BxACGylDGJGV4zXhnVfB43+SSHctBhaiE2DwzJpGQtkNcsO8RuI/
         x53RnMf+QrI0wjjwploRs9ZdGGFjsStByDiNZxOOwrpdihIzXiUBi4wIJ/lkCBdZn9KJ
         xVsEemR3J88VAunyIHEuV/ZNyxoH47XtJ1z3yOzvtcAwWPg6ZhQsNPQDKikyK+EY/5mx
         ISDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330298; x=1797935098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
        b=rvnuZiaOkvNX3AwhmQOqBdqdKbwVV0RwIVWqMw0rBDvTfk2vrpIUu0vfyhCSNMYfai
         tWLMeRzrMf20jhjgDFiqHs8iMKUS/nUdlLeqPYAGwMhZngPFNxcJs1Jrn3iiIA+UoRMi
         3nKNTC5kKLdi4GDambhfg3kLtZoOdXTnrEv1hIUkpL170QZaUvbNv779HYmlFfoBV09R
         2H9NfKhGtRyxKCTHElZSg+/MGgqbLzBXih+jDIEE28CMHaXIjFloK5aJ8ftKvru5D2vU
         Jlu3d8TfoWctBc1uZCnsWFeJ5p3Q7MOV2vstCeZ09gxoqSccZP/Qm2tET8b7tR4mlrH5
         VMoQ==
X-Forwarded-Encrypted: i=1; AL+hErEY87BNtRRYc6TgNFdY9Mnkz14M53cLCHcqb2KlzDaoex58uYCgeC49HxCFZimG1UIRD+ESbVpSyECkqdrp@vger.kernel.org
X-Gm-Message-State: AB4q+uFzgoh7FqA6G31AZlEqDePR4d9ml8NA2WU4NjMVkCbCSRCJ/oSh
	OkRPrDbkKj3cFJ/oj346EeAfxnlWJhnghJEEbYAoM0JduXqS72E4r/i2sy9HuMXKhRG8lUZJ3No
	TDNQaqNPlAjBGK0vPfBqS4o45giJaTo5e0kAydAuHIuY2bXQ93D7So0I6KbdQWphy6pPQ
X-Gm-Gg: AZFdTZdVJKr2o+y12Gu5HI9UBZFDLcvtGrMVUrkQWeo9bFEWZcPgMEeEn5MNb8E/EYV
	g+yaWRxv9DeZ69Bcsf11Sb8bB0OAszkjQS49TyBSbndTNKTgTR/StTojF12z3nfjbd1ohVXam6u
	yY3sdoSbTbB6W3OZs0XYgEs2CAHGri5STH5XzIaU/svUKwG8rP53PbMj01nNleA2q+XL3qlkJ+h
	sr5NFlDLakjMM5NPoGLivh3PTj9rzyOHQ8NC1/o6CmB/lWum3lbJ+KwmX+8XbA94Gqgq8/8a1Eh
	Mf4VGs4fL878M2hByFhYAFzBrom+TF/nRhnsd8tfQgn41BYIVwI9BlGmLsiiOZf3WggYBTHlan8
	s56tFVWrGkzBCCr4aBj35hqUUm0X+lfMDcDdDmkWg3pPwW1jB+zIl9Lu+B2NI2qGbF7avYf8ynv
	0l3CvrBFLWn14r+ODTo/72YWbIDEN2oyZpTueyYwmU86J34jW/LCcPGot6ogQT5FkyPp0bgfMIH
	hUGQ1yudVRGLzm0dnior7qUO4FNHc6sasRyzhI=
X-Received: by 2002:ac8:5d15:0:b0:55f:cf8d:7d4c with SMTP id d75a77b69052e-55fcf8d8942mr124070521cf.47.1797330298388;
        Tue, 15 Dec 2026 02:24:58 -0800 (PST)
X-Received: by 2002:ac8:5d15:0:b0:55f:cf8d:7d4c with SMTP id d75a77b69052e-55fcf8d8942mr124070201cf.47.1797330297911;
        Tue, 15 Dec 2026 02:24:57 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:24:56 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:52 +0100
Subject: [PATCH v5 01/15] media: qcom: camss: Add csid pad to port helper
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
Message-Id: <20261215-camss-hw-ts-v5-1-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21157c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=gL8YbPdMY_OOZm72eTgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX5egMQ0go5HdE
 /jBdJ5UWGhN93iaLaItKohGSMbBnWWu4WGuz5xLM3FpYpWDp8MSQFXrlJ9BXq7/qpKsizPashDQ
 jG2gk59rxsDTfR/vsYynwU21khM+S3FVvylmEPp2FRJwU05woF+fOHNiLAnaICbZOBF1hR+SVZD
 WyIQp9sKyZ6KP/6ZsY2ApRSuOZQK6qaomdFgeCvYxPnfU+pvNDZEk52ay9rC9RNbrNvx/iQzK0z
 cYSK09PHg7OnOo50BIuEUE5GYX9xQWdf96Y1Yk4hhU/ggBMAuLRG5uNPftcbDAzNkKyT27VDlul
 VpQztUcXP5MI1mrONw6XkriG2FUxumZrffsLgi/g+O/PUL1oqkH/N8vA49FNdtc9kXkfFwf0LbQ
 Wei6N3eDesXlWfPau4wMprMBbsG/HmuSA2mF/sARxeiybXCd5meG8X2JLXwzVVtLaTLzu/bVS6+
 1FTQgFiJwcsvK7I8L4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX0Pcnl49wS4AM
 fuSzzsbImWfNEo+qKTexlBrt5KjVSMZXvKAeGvPh4LrLaToHQtyP6ymwuo+3MGHcLlBr92zSVZw
 3bZFZiv/Vp/vPWZ+0bV1sWY4d+E6tB0=
X-Proofpoint-ORIG-GUID: z_cv5l2Vp_CHheaqS88RxwUjenG0kMUA
X-Proofpoint-GUID: z_cv5l2Vp_CHheaqS88RxwUjenG0kMUA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

The function to convert a source pad number to its port
index, and use it in csid_get_sof_seq instead of the inline
subtraction.

Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index e8ecac3505b7789f84ecc233ebe62457b6690ff1..4a8a8295a9e9cd07e6152adfb8776bcb638af9ca 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1351,6 +1351,17 @@ static int csid_subscribe_event(struct v4l2_subdev *sd, struct v4l2_fh *fh,
 	return v4l2_event_subscribe(fh, sub, 0, &csid_frame_sync_ops);
 }
 
+/*
+ * csid_pad_to_port - Convert a CSID source pad number to its port index
+ * @pad: Source pad number (MSM_CSID_PAD_FIRST_SRC or greater)
+ *
+ * Return the zero-based port index corresponding to @pad
+ */
+static inline unsigned int csid_pad_to_port(u32 pad)
+{
+	return pad - MSM_CSID_PAD_FIRST_SRC;
+}
+
 atomic_t *csid_get_sof_seq(struct media_pad *pad)
 {
 	struct csid_device *csid;
@@ -1362,7 +1373,7 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
+	return &csid->sof_seq[csid_pad_to_port(pad->index)];
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)

-- 
2.34.1

