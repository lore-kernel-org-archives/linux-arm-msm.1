Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398383;
	b=vWMG7fljO+gd12YNxm0C29QPNjeAXOUj1c93eTlu3iDnqR5scYrBtAsveFMjxKQPSvty
	 bVeQ4ckIpCNHf6ycGfUFlfQ28ulVybX6EgBHY/v3XfWDP5yn79PkDPWK3gClTI55LdPR4
	 rBVE20vca+4m95uYokaU8IbjdQWRT1xNnsvPLIF0+nXdMmwMIGhrYkYl+D2pZMALWZyaE
	 haAsXuQfFZaNXfFSDhGdApzTkKAcpyrxIkxLIRV90g+4523TVMuZugaP1GP2u+unPhaxC
	 bGP7K779IVQeXLbQAgjhfhaTeC+NQ/WSnGJsUuq8Pr/BL9mRE0iEWvNF2NxisedhmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
	b=1Y1BUor69Iphztbk3EoB/PyL5YrT6aJrjjoN2dkuzzdwJFBqtmayHDrsF1qE/QzF/0R3
	 cOwEEJST7wG84KDg2xric0YLCBUDVA/mxN6Rv5rBRpgE965h0qur/9tAMF9rxVPBQb5+l
	 2rcbBCtcJW0ej1BUMB6WGXhhN6t0inj+0Wh8+sH6RDUBRnpN90XxkOUY3h/2ym7a7Fxov
	 jIphiJ/VqHdUsKlDDI7wqqEQ4lZFihgaK/B4XHW4im6140mkzmxKLW/OYdnH3UskSKEgJ
	 +El/9tX4RYE+FIJOPimMmBDje6+dFhL/E6/11jfau+KthZIbQbVtypUhVVANMF7eKTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bEY/BiTz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnF8OyOZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA378606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA378606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEY/BiTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnF8OyOZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1an382548339
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=; b=bEY/BiTzayp701N9
	3eacS62zJ69GVx5wOyg8McQ+9EMFNi2pH1/3EfIRX+TBt+c8zmq3QdE8i2hlVwYA
	TGMtzaAC6wjuWNLU+JfLgRjqQu9Oi8HAIEsx3SYNbawNcH1cPLnWcFCSVno5JIj3
	ZOejg94d26GsQ/wCSaAKTQAYEgoz7ZUWssDWcHiTzjyT6CjF+hMmnKFULw1THeCA
	rfRNN49QRC5wcolpjXQgDR7SWzfOe8Ulnuc41y1HnC8Onf/gSyvSkinPUbjLmjDN
	s5nnb+XIPBfnVrq9r/p7M5t5sYFC0+pZyCOCAl4FtYuGizMn0+d5dvQbWJfH4DYR
	u3Ne4w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh0ucc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:42 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1456986a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 21:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398382; x=1798003182; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
        b=GnF8OyOZPJc5OUhp2suEfkuxs3/NG4A8DowQ5PEF7nIdCMm0pW5GKf0SsK8NfTEpaA
         r9CSgxMU6VFxYCosI8cys3/lZ9SjJIJvOAJCbBX7VB0ZvGvUzOmeZw6DE4Tu3lJYmkmu
         PQBiRovcDOvIJdQoV927L+dsMHKGTj7v0ROMRMt1GwKbdtti0ZAIhBBsr3NAmhJoe8sd
         wmA+BW43xvSh6/Ohn2Q0u+bY53ikVXtygoB4vqhJwOy1p1BERU+RMngWY1eGY9q/Q+2Y
         irjP4TkhZq0FTAv2ndb4EGMlWk+VeFSB4UlMo21i/mpdEHiOxuoFAx/6jzTu0XaoBFct
         zv3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398382; x=1798003182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
        b=C09ttT9+sHiNuRhAAw6ZQuVtq85fcBljjTEjRDh3zSPS7ylurQoa4V/Z/pUJCIATQJ
         8hssgloIz5kjnBQ6RpWWm7/ZjFJKXYtq2++z2uRRYDN0wtKk5JVoIgaFTBeBgngpX6dD
         y3KnYGESu3OEwPWYwRTxKh3qLmLRr5WtZ+SmCS5x6+0GfiyGefKlb+Oa4YTG07h1AwKz
         ChNNSzda2i+6l/w1E1Ik8H84jE2vsjuQfOGUKF6SaJpCiIVZdCuxt/57+mdy2AjXspeY
         H1jGvDg9d6OtVlMOXfJlNVSgtWfCkudLVjeT8n1FEnIQXU201fdq2pyrl8bHfakIAf7F
         lUWA==
X-Forwarded-Encrypted: i=1; AL+hErEIhgscrgaoq3fstRsZ+lF+sIOYX7W6Wgyh4dCxI24XNQYgT+wNXmpoD+cjfHaxgFT/WenHVHRcozq8ZG5G@vger.kernel.org
X-Gm-Message-State: AB4q+uGBwpmEQDmJCiKrfJPra35AVZvUEFpDyUUuX+c4pqI9bV9I9BaI
	wDwiCOpJp5i2paVDd8tevxoA9m7j/eDG+GrOqSlaOuaXQLkGSZFCeUsQ3OygB9z/fNLStPiVIbK
	L+U9OasqsT6/ho8OZWTnenPsi97Mymu+huvVry2fWEXFfE4XXpDbhxXLHdW6vcBA/qnig
X-Gm-Gg: AZFdTZfbAnvOPH2zTDBtUJOb5dlt4NSSEuFaKtL5Nx+QIjGRrmoL+4583XsRadpcQt9
	0TVvj1jCM+et+t4d7zScvGmYQd2NCJuyqqwZLdnobPe14W6OtCOGI8EMALgxlf2VPAycYNdP2sV
	ZQk2Js9c3UGz2CUfuyCla1vn2l9d3rjHvNn+829ZOK6VFvsdM8imI1ikjIaPcUmaGhVF9yk9yml
	O6aUUsdWC2cYArSmhDWrxpRmQm5PR+H9WqWuWF11CuLwtL48MvAyQ5nVeiA5PCcn6mRmpoUcebj
	j3TFm6UVOSA+nOH2qHqqQaEm5GnQow8QMBSWLkqttpivFkWhArhB/TaMxPg4ySTTwUvz2n0c4+k
	UOgWifA8mdLM0tsNitR1MSC3OlNIQRNG7DJk2DjmYI8PFSsF0sSToDI/wNQm51NjNTbFYImNcYc
	DADCiuJZWwn++zcaqEuUtoy2rUDKcrbJ8VI47oMqmOVLJiOjKE+Q==
X-Received: by 2002:a17:90b:35cb:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b94c93d204mr868316a91.34.1797398381458;
        Tue, 15 Dec 2026 21:19:41 -0800 (PST)
X-Received: by 2002:a17:90b:35cb:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b94c93d204mr868286a91.34.1797398380720;
        Tue, 15 Dec 2026 21:19:40 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:40 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:53 +0800
Subject: [PATCH v26 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-3-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=4845;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=4E1HPuN0FAeCqrEUgd/hm8YjB4MUWwXIGavJTJwSDN8=;
 b=tCV2AbAcdd5IkA7znIs6ENYv4NswJLuK/k0UAcoYF84LfbNE7uSTbWsHWNZ4S5Ns0PhfhXOtg
 M9AB3vDtGwkCmrNOWY15VAADiY9p/EX1zli86zDJCkOi/N8iVfk+4wc
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: -IzVdy74lSt-xLf0_j0IcSZJeBjCQByK
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b221f6e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=z-iXM9TJyjA7tvrExkUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: -IzVdy74lSt-xLf0_j0IcSZJeBjCQByK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX0rKzU0Pxb4Rb
 07iuf1JCNf3ac8sHh2qA8ufuyV69IYjDLF+imfC1OoR4ZitBXSb6huTOLvJfPf/jXmKqwUU43At
 bb1OPoClwf8bN5GJVlzvbKePXPl53Lk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXz4gbYldCVdh4
 YoHFQcL6upzHIsmVAtoUhP0DPyB7zIkY3BtCzFQy9UCCNP9qaHineNxnuAN1veZ4FjZFlN+ulJF
 ADtywbtpbdI41p3O6rUFzXC1SfLNT4e5oR10tzHqTOlRybkdbUxBiHIeKN3iIwsWZwzbwGpMLDm
 ICkECv8tAQiguap452AuuNHaIaJQERJ5EsvCAqtfiZOFvvRP+8B7dKIKn8rujhJCjEbppZgu3wK
 rfbmfXJkAVZRjHSVsouGcaGZfHo46Kk9YVDCSB9IG94dSA+3tdKilbwKQqH3iIk/461BC0WtULK
 wM1bvgjUCNU5g4Mfouctmc3lhSimu2GYY3HrftexZtGp8AZukeXvXmqV0+qksHY+pLNtEGP5krS
 +kyKp1VhopHtfSLGSa5bPM7vdFpw0Lwl3iVhjYrC12iohqMhR1vRWIUv9x8l41qIB67vZMk+dL2
 71azlkij7rc6ERTV4vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add tmc_etr_switch_buf_node() to switch the ETR to a free etr_buf of the
etr_buf_list without disabling the sink. It returns the node of the
switched out etr_buf, so its synced data can be read while the ETR keeps
tracing into the new one.

Stopping the ETR, swapping the etr_buf and restarting the ETR have to be
done in one critical section. Otherwise tmc_disable_etr_sink() can run
in between and leave drvdata->etr_buf out of sync with the hardware.
Provide the sequence as a TMC helper, so callers don't need to know
about the locking of the ETR state.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 70 +++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 74 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index c32cec14477d..d9073d3890a2 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
 }
 
+/**
+ * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_buf_list.
+ * @drvdata:	drvdata of the TMC device.
+ *
+ * Stop the ETR, hand over the current buffer for reading, switch to a free
+ * buffer and restart the ETR. All of this is done with @drvdata->spinlock held,
+ * so it can't race with the sink disable path.
+ *
+ * Return: the node of the switched out buffer, or NULL if the sink isn't in
+ * sysfs mode or has been shut down, there is no free buffer, or the ETR fails
+ * to restart. The ETR is left untouched in the first two cases. If the ETR
+ * fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/*
+	 * tmc_shutdown() stops the ETR and resets drvdata->etr_buf with the mode
+	 * left as sysfs, don't sync or restart it then.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    drvdata->etr_buf != drvdata->sysfs_buf)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	if (!curr_node || !picked_node) {
+		curr_node = NULL;
+		goto out;
+	}
+
+	__tmc_etr_disable_hw(drvdata);
+
+	/* The switched out buffer is free again once it has been read */
+	curr_node->free = true;
+	curr_node->pos = 0;
+	curr_node->reading = true;
+	picked_node->free = false;
+	drvdata->sysfs_buf = picked_node->sysfs_buf;
+	drvdata->etr_buf = picked_node->sysfs_buf;
+
+	if (__tmc_etr_enable_hw(drvdata)) {
+		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
+		/*
+		 * The ETR is not programmed with the picked buffer, and it may
+		 * retain the pointers of the switched out one. Keep using the
+		 * switched out buffer, so a later sync matches the hardware.
+		 */
+		picked_node->free = true;
+		curr_node->free = false;
+		curr_node->reading = false;
+		drvdata->sysfs_buf = curr_node->sysfs_buf;
+		drvdata->etr_buf = curr_node->sysfs_buf;
+		curr_node = NULL;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return curr_node;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_switch_buf_node);
+
 void tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	__tmc_etr_disable_hw(drvdata);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index ff2dbd85415e..917f88ccc00c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -212,12 +212,15 @@ struct tmc_resrv_buf {
  * struct etr_buf_node - node of the etr_buf_list
  * @sysfs_buf:	Allocated sysfs_buf.
  * @free:	Indicates whether the buffer is free to choose.
+ * @reading:	Indicates the buffer attached to the node is being read by
+ *		the user.
  * @pos:	Offset to the start of the buffer.
  * @link:	list_head of the node.
  */
 struct etr_buf_node {
 	struct etr_buf		*sysfs_buf;
 	bool			free;
+	bool			reading;
 	loff_t			pos;
 	struct list_head	link;
 };
@@ -467,5 +470,6 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
 
 #endif

-- 
2.34.1

