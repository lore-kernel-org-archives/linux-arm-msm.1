Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245167;
	b=f66LK2Aq2MCs6fjVeeJy4rtNtC9MlRZ0/DqXoLbAr30CSDe68UOez79aMP/XfN6AeN9+
	 95zTVfUWYwimAFHBHdEYojzEQK/cN7tSMqSqH+AJOsggOSdDokhI/RJXLqeEtVLSKCzqE
	 OT6O/5WX5h5/iYY+kAy9+QoSXNK/JR1MIk3nlVZoIFUXOgofi8r9fWqien71cyf7T9igF
	 ywwlD+rTtZeCx45/4AG3f4rWuhtOIjiWRNdQiaNkk7DKTvNdpO12goXWdWAONvhTUPC2y
	 qYZupd1825WtRdXyEM8HLN/wHI93FiaNpugXqH5axIGO6scTeKC7KBcEW8TzlZxAMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
	b=unj4RPvd82G716HmNoi8RV5dm1Hi4ou4cjico4H/aPZ/B4AM10MS3p9/ZqOuJf4geEYU
	 3gqL2AdV6+pjhvXtabriOyYi9kibfabEE+qmbcepZSi/vDxfleMkJv59ty6UiTsYenk8a
	 54E1PPlGWLFO0SNHra+8KZ+L+4qMX8K+SUSnq3JC8zantNql/dqV2hOMamJSZEOgWbjjE
	 ZoWOPUqj9d5P8HAGCFbhEVdCK9ynck3RxWUfNfPXnx9MFLvetG6j7HQkpwMkgvWwPdBY5
	 3YLx3JOwK9GhKHpkqEG98og4gopfdYBzoUOO5O3zqSRsR1drO5cwMAYfg0M6FJSBong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0g7uozt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6TBwKLU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DC5606A69B
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DC5606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0g7uozt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6TBwKLU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6Oh3230120
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=; b=e0g7uoztLRL3N+zU
	i5ZJPWgmlQENdcwRsRJxHVDiWOy8DYIorEr57v2WCya+GusR2YbEpBau/XBysDvA
	kJkU0dPeA782E4wFFQ+r0U/sF2MiKlPIXEkUWEW73Ry03aqfIe+RNh4MMmO1fANX
	N1+cqJUuBvjX2CAcT63P/lirMmynynKvc12U+baQEj8/KpWuyGAn/CZ+WSktBc1p
	4DR6vWQ36N0CBQizbxim7mdDIGhyDRCOzRErfPXoOZwpekf1Tn26aT7mLaC7hrQN
	gSpd968bRHoRmL4nWbNH3Kn7ZhvBvZ0XtEeeODpA4bSHSCEpKFlZVs/ZhhN5gmkO
	b6GzQQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98dnf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:05 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1870476a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245165; x=1797849965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=R6TBwKLUEFv0qrbeOFM/AudxnmDw+zrRCPGTfVyPMlJ8Ic8+1glAKDwZQnIrRPnsfo
         hknGuX4NJc0xbRTissFQj4cor24qHlFPsMzVeVdLKMa588nSQCV3sKPARSV5PjgCblmP
         Mm4zmvdHC6ojsGYNcRULs16vbeGs1NfTxnmZMSdj3WKOpTxp8z9JIKYm1OawF9EjDDK4
         JJuIUGB+PpiYEGMlv/5nEvsx722iBArrS/W8+4e40EWAppjrOsVowqwgs7syHe5ryXNY
         hAc8iw3/aROxTquFg4bCkLPOn+ptbIjOcwiLlLtfm4DbR6vMwVp3+dqCVd4O17hNsQTh
         j+iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245165; x=1797849965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=RRM+BMfj1jtvD6zrWeLixO5VPzMFjkBKy4UDZKUdmJXVXu0+ImuH0sj7iTv6g5VU67
         8bYcM0wy0PYuGntYt4EFwuXVfgLLb1h/F2KDrwPa+mMerIdVnhsBkHVo0kPfmkUttGxf
         4Yqd/bOWFTjJMj0pN0oBCWzlHHpf0AA5+WLg0Aa6SzzZWzMFWfXaTCeddftD651/zNWf
         zB5XYMTPA989R0H54VnqOvgpEDIHpaxHHKs12WlkDM2E9xdv3hPX1fVCrxQIMmOE0e/i
         3yughqw7eQoCdiuyIXr5F3kbGGbsRimGNiUlzFgUaSaTSEnwTXRlgjMofZ7Ob7Rj6t4H
         yKGw==
X-Forwarded-Encrypted: i=1; AL+hErE9w1rVoTx/ngI5aWeUcGWsb49sTFaCRXuxe63ACl8gdaCUd0s6xnx5mV+iHptiGUFSejJS5TVLy05ghIZT@vger.kernel.org
X-Gm-Message-State: APuU4Z/H7hF8+azc9iYvaSMjFvAW3TZPll66oJazD1mIdZqTCiamqzch
	25aVuiAIQ6hQW6CA7gF6SKTUnVvW+Pj2G49hJ+EGIc6GznDgjbdPiRyk5xmi/CY7cW4enHrkLRK
	TTO4YaDcOgeMAXB4cWgGlXFpFBe5ltcBGeifmh2OkIg8e3/jB0fFU0TUvwy0I4yM1xlLO
X-Gm-Gg: AZFdTZef3Xx7EWaAHDQuClMOXGIybCy0rkrtm5jxLF7mGpYHHs59a2ulqOJfOmRbC5h
	H1S7lhRkDsJg4VXljG6qkYon3DUh/+ckLypIU0sm/x0J8JfcL7Vu0oC4PaaeOGEWLrZokmhIEh1
	sQ2Hcge4S57WBNH4ja8JN0VZKyy8VvCNJv4iyOdaFcP8QBiB/kyyQstN5RGk9JZAiZotztBn887
	key6qLmQZ15UCuTtLkSeB/rI4yFgrlyEbLcRlOiw7UkvPrOmf4a9Zaw/qCRRxyGjuqY2C02qNcD
	WYHEvSdhNduWrtw6A5W717OPHadFope3ZG+YaF/yG7EYbL9QvBm0sFHTyyk7qIAaXtPh0kk4nTb
	zMWDVnlpxMrswKExsgMWrWNTlbfwx+kdQF5TBbI/Jn0awXM4n+b0XznYgwIMCpHaLW/GrMq7yIq
	6qaGE5Rz2cCQRqKZbGQ9e5D0h0LfymWf+xtRcFnRI/gk8e/B5u4A==
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341055637.12.1797245165138;
        Mon, 14 Dec 2026 02:46:05 -0800 (PST)
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341021637.12.1797245164602;
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:29 +0800
Subject: [PATCH v25 3/8] coresight: tmc: add a function to switch the ETR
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-3-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=4932;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=Yge28cDKPCPFpH8kU1rZDRIi/+dHGzJj9r+15dZ1FZc=;
 b=07djllTGCYSqEUc7C6JhyL4JtCoGYX81UH2hFwQgtVj4BGI3vOKunqMZYAGQmErP+dsntd/L2
 8VBaKFCFLpNCeSasHt0X0g6AfImVEIwJbjNJ0Gtwvov9pH5jYUB0QuJ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fc8ed cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=z-iXM9TJyjA7tvrExkUA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: m9-cd-NQE7C_v0PSwv1WiEjhyZRajeM1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX6at5IKuqyQRv
 aplUQ1czdtZ+H0JDwLW8uH8bqoAQRlbw3EUBoESR5q5PyqiKFKb3yXTB64daVOrzF8EoxISwlTE
 HhmJOzqJWWAzZImz6lNB/goOxezRSzVRnseWlbaG8RSSpE5da9B4Zla/CFOEcLERNN+uFmXxzsn
 NNYMrB9LylmphF+pNvMFuyKG9u0u0L/BPuCY5LkBrTYzTUaSKRu46Opmn4cKXEhMofEuOY8Jsy8
 7lZYx2iV4lRG0ZbaUUkp+1HJ5YnPfgoQTk7y2pwKu9tGrAkZMfybzZ6Vqthts6WHewX8brAGm2I
 mbY2fy7i9xkVkzwMGFWad/FNGf5+nkXSgD3EGcawY/dC2PXg0t+JdmcIkbvCNpnvP4PY9frv052
 /aygcLGrQqrC/oMx52NE+uQOsbech1K0AbM8TTnH7FEWApxcXvC54H3ZBvniCnn85DFl+CyCg6T
 seBUHB2HOMlGRaG805A==
X-Proofpoint-ORIG-GUID: m9-cd-NQE7C_v0PSwv1WiEjhyZRajeM1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX2puWHXnWTQ3F
 LbnGPtSMMpJDVnV2+SQM5ShHSU3qvj98C9hwgKyfRiV4QiOrPX54m7/5nRzNwsqy863FUQ3JfJB
 YsK4IX1+yguwtu51JUuvUOboVmnOe0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042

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
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 71 +++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 75 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 03eead4176d2..774f02898545 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,77 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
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
+ * sysfs mode, there is no free buffer, a buffer is of the CATU mode, or the ETR
+ * fails to restart. The ETR is left untouched in the first three cases. If the
+ * ETR fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	/*
+	 * The CATU is only programmed with the etr_buf of the CATU mode when the
+	 * path is enabled, so the ETR can't be switched to another one.
+	 */
+	if (!curr_node || !picked_node ||
+	    curr_node->sysfs_buf->mode == ETR_MODE_CATU ||
+	    picked_node->sysfs_buf->mode == ETR_MODE_CATU) {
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

