Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660252;
	b=UlbBtUMt5NSTe6JtP/aj/IFyJceKQetX0ImIAJP7O/0buw7IDAPvV05z4bfUrRmrEXv3
	 V9rDTjtRAkHX+IKV6WwhwvhFPiuS/YUpo3iQsmeJGY1yHVBL8Rqj5yWm1zdglIw21DNTM
	 YKkfzh/X0U6j8ilCX4CnrSDKV2+4II/9KrfgLGon3m9cZ15cjQcQ3UpMY5ifvLDyNyYum
	 kQWNtBLgEi0Z16sxbB5T4Ck5etjdkDIgvpVpGzZQu0UqwJVoHvZZth/yxnFCSpqnVTKEZ
	 5be0aTe5FWxcGxsqs8AZQE3oojPhS4lFkW/JNYthmhUDU5NQZh92Toa2DpZ+RVGcXpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
	b=5IJTJfCZCOQTsYcBA6HkDw4ztLCKETOOTQSMoqKCxvynLir09MCCXEGbnCp2nb4hts73
	 bftQp+eG9YaCzwlCg2nsfyOImVNeRp/sT9OOnM27nShqResfqbZ/JVTpveo5T3aLRv4LG
	 FwrfqW2cJ7PN7LS1/mXf5vpsvbqfcSg3bzf26/ltbTkQ9vRs3Ov7+RZfctlYvlBeW5Fki
	 VYQ3u6vg2rpRwZSeTvTB8N7obvJL6vuqy+mrVuf1h39cvk4seO641Jzj3LASMlbv4TEW6
	 G0H5tpZ/oUpCjMK4OgSU+v+o71rkadvrTjLtCjNSZXHVianXhIqVivQrtFtUZ+hsacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jp5ThwcR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EF8606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EF8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jp5ThwcR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FX1ri1522825
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 16:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=; b=hH3NNMNrX0JW6aJc
	xLHKEMhECE1tEYZMb9ss74CUaffjOfT32whhyWsmmuQrQ7K6xyA2NEjTzS0TbOaS
	DHJi3LlOhWe2f3ES+XXm9gn0U7DUYLZHBy42L+6lInlT7gHc1uqeckZaUybM2dKV
	sKQKVULfX2OvuRx9gGW2FdbuOvESvlsDK7u1WsleuZ5yyheNPMKN9aVNgLRsNDY1
	243GbvJ+HbVSBS/fr6rT/NiKBBZhxe0zg8ZIP4KF1a8XKG/QYVjugX2vIafiDZxu
	MoU8BQkp3EwzElIp7nR8fxUEPzcnNJNI94L+bISeG1yMxr6el+YNDO2xELSIyX6m
	hyzMQw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9jg16-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 16:17:31 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b37869f851so47353197b3.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660250; x=1797265050; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=jp5ThwcRaY3D4I1bX1yebCWjE5zY9zl4qkwHVumyVIwouEsQxKtZu9TtiIsIvq3s05
         LeyAy5FnaF6blMDV1ZJXHRiixDA/b5s17Ql54souPb9xQWOYLbhOR3zfmbkavSq+/i/g
         3Q5vVTUDuvWZKA2+KjgDptmxq8XYRetJc425HT4f8Qi81rVlycoKsStx9cVPRr+ryyhL
         PfKJEaPQA0/Ih/sckGjPpvxF0SqVTH5poTW9mYcuM0Wsxb7UMSgEdQ79QIxORzTSnvU+
         Ra4OcPSahyg0Lu4/cnGHeuJdwv7/7ytKpXE3tYzqpKM2MgPRlAIKoyxKobfVTbvBoT3I
         88xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660250; x=1797265050;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=fu7RW2974ID5BMPImuoQ1ciFdujBGpK9Saj9tWN7rejQiWpsHh3QKLOgBuVB9Pd7al
         cr6oEGvLGyyppoYr37L3Uxl4y0Ii5N6iVqSC+lxXJBb080kEBAjHgbFQ5JaDdd0S9hXv
         BePhZgRl4VCOtySAmTtXufIlaGNl0TeU6QQtLfi/JGEgiwkAzJt8V4JLFjhy06yfI/9i
         L0p/mkJLjZUWLsXiBo1ofGkCl7PbPwriFOw/PGILXiM/91DWERoK5Gg+1fCOwdGezpWN
         bTuWw6QaL5ji6TDNKWQrEOO8L9vDVUCNZeVsgFuC05pm1PT3sD72rieaWsdY+VnpgxR4
         T4mA==
X-Forwarded-Encrypted: i=1; AL+hErE3PGZLTen9PQkl9SIqIwP+8BLtjD3N7xDwKooGUry+kknQ61ewS7+5xsxbSjt3yKjOHqsArL++rxi0VBNo@vger.kernel.org
X-Gm-Message-State: AB4q+uFhAgbE7GR5V5qx2F7taSzy9QeXJ2mkDBqmsAUtkww7U3Gfk6zW
	9mJgqIFvKPgen6c3zzocUkN8HuE5aHWF/saNomG/xwMp/hZbWFebnZRoQZhST/ScNcdWfPqYB43
	YIkClYMttPOvROW4iMjeW3jQF8vzCBqVb+Cc2Q5NNViIKaJR9NeOcu8060YYdZE3hBmCF
X-Gm-Gg: AZFdTZcc6N1SqzgPv33lY1jRUocrReLtqIwfSRGrB4i/JeAukhvq+U89uLKylFODmhz
	MfOvnoTYMBDTrMTKYOkSGFkXCEWyqjxrL4Bk7D5TRPYNYDPkMhlkFr4dCvb8QhF5aLVesuvaAvX
	pZzGeXU8JwVuqwrlfT0del3q6fUn1dz+7Pqgmi8UH1addwBerX3fmE0j91ercXNz8eiVBtT8AxS
	dUUpYXYFVN0Bzp7t3FwCP7LTid1LVfeciqNJyp5IFWFcHgrR2C9Alxabzixq2BBLNz9igBpBDlW
	B35UN6VPjUYYvSNZfMb9YJ3r3rQ/I+Ul9RLEk5f2t8gZ8SROBBaV/57tusdoJODKywPXWRL39J7
	znKXXRbcdTEpCEntO0oxyC0c7ZcjSwSGt0j6eow8TMKyBkrUdj+WxneY=
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501477d50.159.1796660250383;
        Mon, 07 Dec 2026 08:17:30 -0800 (PST)
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501460d50.159.1796660249765;
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:17:14 +0200
Subject: [PATCH RFC 1/2] remoteproc: qcom: pas: Add a detach callback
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
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-1-86f0c1345aeb@oss.qualcomm.com>
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1996;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=pjXK0fxAkwxD6/ohGrW60+1dcPxRc/cOZsm96zxhC0c=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwU++jj2jBUAEzD8jFoFtMhQwNC89wD/zdul
 Zfd66StzmeJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcFAAKCRAbX0TJAJUV
 Vh2NEACzKRWIMgxDUpJtJ6k12kxyZUKUwxBBpJgeC55IIgyO4o4JKtMRnp9hihoTFzZ05Dyl19v
 R8foi8PYGoe+iJniOuZXcTSGMz2oS1KEUeS7Ktww0a7MhuDeh9TqF5MQNkWBRV6rPdO+6LI2HBa
 kaK9w/l+8SXdEjE1OtjOfgbHkVguRaZ8PtiGduAS1dCXotDsbduZIF+EvNDdAIM8IuNzeVbQSoz
 yw7vwBtRQjxTBNgZu0HJ+H4xoFZ9hMWrEZrmLwrLBJ4yd8GMSjfJrppOFStwolMpATb46k75qIz
 Eh8adwHpYgfs5iSqMnYM6trikwcrCUkooICqgTI2u6xLqT/FXERGkVEhYWfPM/rPIZLP7wUCQQw
 FpVmxAveKwUZSG9Genc1kyKfWE77geEx0Z6bdfbpryLit3sFRPG3sOTT98Dpvqia/7vX8ilNJTc
 pE3a1gob1kqjR0Qt1HCaq7UCoFXkLmv9dqCQ1ewTRaFLwfhsYDQgqNTzVWjD3MOkxUgt+5IQXvd
 4f13s83j5MENbqJPtKtppxY6tB683E+Iq45kQCWrf/L5SKpOgVRJzrqYCcA7yqOZoDba4GDRwzG
 c1neOBQUd6n758wca3pD7xZ5CFdlHNqFDO3dzHR3J4lqKSDpDJRku2baOPLRq4RYJEO2VxlkumU
 m+jtX6PCQ3/smmg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX5/Mye7NV3oHA
 Aj6VUZvCiRIWvofw3HyH2glClAJmiTZCOsq9s4tiPLmG7mo6ct1S4YFh/rBK2VXawmfmfRbMzDR
 9wOxwVsf/YxaL1u27EkbeQTxzre44ft1loR7UXQookCDxLLeQmJtZaFJ92TxE2Yxxu/WI1KGrkh
 auxTA0qvhIdnM8KbsSnBVoePJCDEyPi9kvdU6ppQvRwlSSJ839YkuJEtX6mE8S4aVGzxADxjk4N
 8OKV4tNwILnmxoa4a5OVb7z8ayF1irNLNRi27lk5MLrDKQgOjVfCH/pf/FlF1Z+ZWx233ZYNY4F
 fhhMwV85caLfBjz6vjyG0fHynMDAuFe9XGSX1sMoR0jrOReit8FxnyFKjHFqDaTZM5PRqnyU2YY
 r7Bk0SwPdM8/W/zZTV+f3M1T+NIKiS8HKZmmcDNGwrbj6Xt0WtmZwGVZ3wI0jsWnuBXJK/LPIz5
 aGSt4r+SQvgi68QaxAA==
X-Proofpoint-ORIG-GUID: CLf4vkFQlYleJt1ssWaUJ3Uncfm0EIFv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX80XRmrffdBi2
 Ya0/gyGfeSfdH0rtj/y8YAgP2o4ipRqbqUr4yWNX7av/tqRO+gMQbhHCGz5IUiOG01LEW0XyFom
 pDYV8myhg6qj9fNhVnjLJKvy+uNRPv0=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16dc1b cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7z6prjMRDAWq1reYcX4A:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: CLf4vkFQlYleJt1ssWaUJ3Uncfm0EIFv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070054

The remote processors the bootloader has started, like the SoCCP on
Glymur, are attached to at probe, but there is no way to let go of them
again without stopping them, which needs firmware the kernel may not
have.

Add a detach callback. The remote processor keeps running, only the
watchdog and fatal interrupts must no longer be treated as a crash of a
processor we are attached to.

Note that a remote processor does not reset its end of the GLINK
transport on a detach, so attaching to it again only works after it has
been restarted, for example after a power cycle.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..b29ba49bc93e 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -606,6 +606,20 @@ static int qcom_pas_attach(struct rproc *rproc)
 	return ret;
 }
 
+static int qcom_pas_detach(struct rproc *rproc)
+{
+	struct qcom_pas *pas = rproc->priv;
+
+	/*
+	 * Nothing to tell the remote processor, it keeps running. Just make
+	 * sure its watchdog and fatal interrupts are no longer treated as a
+	 * crash of a processor we are attached to.
+	 */
+	pas->q6v5.running = false;
+
+	return 0;
+}
+
 static void qcom_pas_coredump(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -628,6 +642,7 @@ static const struct rproc_ops qcom_pas_ops = {
 	.load = qcom_pas_load,
 	.panic = qcom_pas_panic,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 	.coredump = qcom_pas_coredump,
 };
 
@@ -641,6 +656,7 @@ static const struct rproc_ops qcom_pas_minidump_ops = {
 	.panic = qcom_pas_panic,
 	.coredump = qcom_pas_minidump,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 };
 
 static int qcom_pas_init_clock(struct qcom_pas *pas)

-- 
2.54.0

