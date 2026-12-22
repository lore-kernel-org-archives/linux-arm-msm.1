Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921493;
	b=U6c2JTUGCeYz6h/W6iZIXQI1cREy8LT7xs0CLlFyaAMutpo4Kq5svZ7IANPtEvCk+xc8
	 J1/DODaxPSIoiqZkJhJTlPPg/1TdsvWwyChIRWk1ZiLYldjjOxg7WuWWYc0NXojcfNbAT
	 q2/h9gNI+0FA+hvox+o96FcBtSUjX2Pj0nf00hgLUGd2bH07FUsOPVa9PyV1wblI29MeL
	 4CZCIszODsD5TbGrxNZkD+MGXhBLt6tjhv9bk5NgdNR7zKXKPIoECezOLE0csSzS1jucX
	 bI9fC2SS6f7BSEPcSj0AlvkWy/CO0bGc7z1D43gSAJeZSfVFcVMlSS/M2JX6lyruK9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
	b=tthUbgTZrkZwRS4oiM5BtGifBsAR7FByAY0jrpmntzFQf3BPfwlmID9Gn99AubmOua0v
	 a6QkO1PUv0lS/LEOwGMrQP1dbx4OZO99rdUt4jKiv+2wL5+SNMa6/r6uipUyjcwgKIpir
	 ooF0cwgpW5wxXQ1kPAQFw3lBLPr39GNvXlnhnXIoq0ZTGzH4FLmOV4tgTZvEeuqEiVQCf
	 ejg8QJe9Df+VEh3nQi5WeivJTdbc5ClRnIaYPXhdqZh649vePQhnCrhiBby9easEcn/Hy
	 kcYP9/kITwicY6ePdFDwRDplgINblZks0h+rapWxnlUhxBIG06lSGg4XR3fsw2u0FlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaF2AMIK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B4A606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B4A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaF2AMIK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V9Tm1464564
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=; b=jGQbSh3hJq6vsDcN
	VXnGIiN5LYDJ75v6XetSzJzhVa5bfrGXuzncvNrhlJcaXi4CcNe/q7ZMU2+Mu5ZO
	IJOZDqb6I2JIDlPZqgpbX9AP+7ls4xIYvmci0GGqOQzv344SkGYKJzGe5d7IpW4b
	slZMy7j6HJoBwCkI2FtAaMrIZP6zOKWZ0oekHFcoP4duI1DHoZJ7HfC5PQOzgTRp
	yzRAYra9nz85aHzdg2l9aCeF1JOWj5fzCB6dwPDG1RjFs92iHiJAcmVD+MFhliRE
	py1vlufWsxv+wuiAXxMDuyL4OCXgch2z4XMWwQx1etJfsFZ1Yq2ZkFWW5rMogAp0
	25jC+A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s33ba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f712ccdbd2so4648285ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 22:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921491; x=1798526291; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=DaF2AMIKJPhJn/1+vtIcCbU3IhtXzb0qCcVs4YwHuhtZXXzhoGMSmJDA835RAnUkAn
         GDkatxwseNFeURZKgAKgtBClaNNR5lCIM/dcjy1uEZAClDYKqDBRotHT5tHj9c5i+dIf
         vKpxk8xLayT3mSGVp1X7p2yXsxuyqOdgZiApVGsLslwWg7nNnF5mw0fUgocEm50dmbf4
         RGz4om/BBaGbja6UG/zJcQd7T+ve/pEVYsmAXIIXjLW72XTLJjQP7XdjnRv7eLSWaCb8
         D8jtLRrxItl+WMsf4gctjXDVlWb0pQsSWCeknYVlveOH2FKw5+Tp13YBBkCkYAdSOwO1
         yoAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921491; x=1798526291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=JUPbcTUVrjSzFeSvLbOoGnJoShDVGi8lqxQpa27D4UO4Bbs0sdipYDTdJbqPHbWY9x
         6XUiT1+kWAPeLS4+xFgbMFT87mhjGmGZQQ2XrkAl7N4VtjmCyJe9KBkrjO160f+W9Cw+
         Op7aEXyx+P/ATyMOe5+wRMIH6MvAjkGbq0X2/n1voTQMcaPTAv3y4WHHQZK0Mb50p1YM
         EOMOA7szISAhzFTOQPpkooSuXwd0PLq+bBt+wwfegyCk3HbaO8QMjTA36iCF2OzXre2Y
         arFNUmFP6paUCqPiCDPHRYYAYertJzqs9dpWn3y96iF26MxKbInyzo8EpPkzDtBGvWds
         luPQ==
X-Forwarded-Encrypted: i=1; AL+hErETv2qyzNC7J38jONF8o5gJMjoz4E9p2ebEzEUKQIVELeMwB2J1SZp+EnvcdREDoJGos98+NikFdXyXPohU@vger.kernel.org
X-Gm-Message-State: AB4q+uFbNa6J2CnqNsy4ttHaIjbZOFQCNtnArjzcyPe99y6860awbXq6
	OS3sfbbAkNlyj+1btths+8MsZdJwcev6UDd0GvmtGceRafpJFdeZ7h+V7f7f4SKgJWXZww5u9Tc
	Lg8yIgaNE527Y7PO5Jvc9JLFzPyQS9EMOK6/j4EWJwMCAUxSTFSVozAZnERCkkj9NJxor
X-Gm-Gg: AZFdTZdRQV9CwSWU09wpA1b37tc9np9Oa4TOn5V8B4Gm4fxgrnxJTj/MUR80/0rUuAQ
	6LZXyGMg74FCxJOBvlJ218MNeRDuRBSQIwfaiA2pqpqyGmxrDKS8mGzSTXbsCklFjAW6bRnSVc2
	xxBMzrjfb2bHNnwxlK91vHzpAaeS+zl1DYSNJTYBvoUtwBBVC80yeypuMT8pE0QSpD9rR43lQgN
	Wuw2HC2xLe50IxKJwF/MZFzXvjWJP8Ubr3SRTSNVxlTn2MH11Ue7+XUV48yNLTXxOi+HV+CXShI
	DkZ7SNwof+U0HysfRyIe/Sy5NksZvJ770okS6E5+0+jBt8pmV96PurOMcKWww0BvySSkespL0KW
	kb3NIkyD+K8PiVk8C5RGo6MNHxnCvNMZZ31UlY84i4tMQGugV+fOg1Mr3X5m9e7eQbwgR3jJTeg
	OJmLO9E7GKbA==
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439445ad.32.1797921491441;
        Mon, 21 Dec 2026 22:38:11 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439235ad.32.1797921490957;
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:43 +0530
Subject: [PATCH v3 1/3] drivers: tee: Add tee_find_device() to check for a
 TEE dev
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
Message-Id: <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=2261;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=h0KjNoWhKFdMAJLrCv1zyLh/gWaCKTMv1sz2o3E1Ago=;
 b=apqI23X2SVZ9+M8A+ttaSq5YBDVyFQKLVyzVwDjzRtKOC1kHelynpGf9RP1QdE/TvwP/zR+/Z
 YvgROCRzc1bBZo+i4RJIFcrUR5DfibuWA8zkzVDZ3yvGhd1AJneFOdL
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/uldp4U4qidj
 eVa79RcfpM0+Vgb1InrPO9lzbUbzjxQ9h/1lFH4a6LmfoNFASQqxitYpZF6d7Q2xm2LSgEtAzFn
 EGS4pLzq209Ngh9CC69dAsGIPNvx+p8pyAhPKdAtQsWGGDTsuZa/UGVzc/hvFo5GhQroOwUhtHS
 j3PQWkKe9dYrncG00quZsgdf6X8kctwYptT/u1qiO3Nzc6qtnFTZQVYe0NdO+T5XyWjB+0dYEa8
 UleS1OLe86r3zjT0doSUdsNHjSa3N8uaN64HSNeJsGXN7U+6MqTN33Q43K5jScJbf5saiIClRag
 xEcij0Ypx7Ia2lrURsnGclBoVVTG23utGUwNTTzKHWmZk26KAoJFF7HlNa2VG8AGNiS3D1e4xeL
 C7patIySQsZoY0MaccpEBKvdIcclcB3bRVfabEFH9jAiGP0OOsSleOd/rzVwAcqemTyaNfFQJVe
 V0se7aZsz4uwteFUgBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3M/FICbZmvDx
 DQFKvxBnJWHD2TSw+J/faVSN9ijdvqy9mm4fLebCnUI4Oo6YiHWu31KFJl9lKt4Mb8VeOyF5NCZ
 AW8xRJ5QLBky015H+1OarV2624ovKz0=
X-Proofpoint-ORIG-GUID: K6u183aegAo_oG3KiBPbuduPcIRh3w_U
X-Proofpoint-GUID: K6u183aegAo_oG3KiBPbuduPcIRh3w_U
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a1ad4 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=r8AsWDEhhASc3DpKGSEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Add tee_find_device() to check for the presence of a particular TEE device
registered with the TEE subsystem.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/tee/tee_core.c  | 18 ++++++++++++++++++
 include/linux/tee_drv.h | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index 1aac50c7c1de..e28eb22b4d49 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1354,6 +1354,24 @@ tee_client_open_context(struct tee_context *start,
 }
 EXPORT_SYMBOL_GPL(tee_client_open_context);
 
+struct tee_device *tee_find_device(int (*match)(struct tee_ioctl_version_data *,
+						const void *))
+{
+	struct tee_ioctl_version_data v;
+	struct match_dev_data match_data = { &v, NULL, match };
+	struct device *dev;
+
+	if (!match)
+		return NULL;
+
+	dev = class_find_device(&tee_class, NULL, &match_data, match_dev);
+	if (!dev)
+		return NULL;
+
+	return container_of(dev, struct tee_device, dev);
+}
+EXPORT_SYMBOL_GPL(tee_find_device);
+
 void tee_client_close_context(struct tee_context *ctx)
 {
 	teedev_close_context(ctx);
diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
index f3c5e106d853..f592c07b7894 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -215,6 +215,23 @@ tee_client_open_context(struct tee_context *start,
 				     const void *),
 			const void *data, struct tee_ioctl_version_data *vers);
 
+/**
+ * tee_find_device() - Find a TEE device matching a predicate
+ * @match: function to check TEE device version/capabilities
+ *
+ * This function searches the TEE class and returns the first TEE device for
+ * which @match() returns true.
+ *
+ * On success, the returned device has an active reference from
+ * class_find_device(). The caller must drop that reference with
+ * put_device(&teedev->dev) when the device is no longer needed.
+ *
+ * Returns a pointer to a matching struct tee_device, or %NULL if none is
+ * found.
+ */
+struct tee_device *
+tee_find_device(int (*match)(struct tee_ioctl_version_data *, const void *));
+
 /**
  * tee_client_close_context() - Close a TEE context
  * @ctx:	TEE context to close

-- 
2.34.1

