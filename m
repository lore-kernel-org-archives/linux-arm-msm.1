Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436231;
	b=OfcZ4iorzSEenoTFeI5S1MWOnAaO+X7mszhZoznd/niLHULDwGJ8kH4M1ZwO/NBnrFmQ
	 OIglQYFjTBOLeL+GsZ3p+cG92h1gj4t2Zq/q1McjwWAfIz0Je2dx82g2NveMcirciEkr/
	 RY2R16PtshVQnhCUVPBSrzF7Kbxmb4ISqImdwPE1CReyCJdLL8txjYuUNfOHQHp+92aNA
	 kR52az3gEJbNMSo71CKFGakwEKAKKXS889EFwT48wn91CFz6qeL7r68UmMiJhSagqcm89
	 XEW+xUKELw0UYzXXhIvEsgqXUkNHLi/naltEDlwDQHQ/B0ncHafacxoi2e7q7gAv9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZP2eHMojbvLgXGnkndB+N23H+ecMA6vZaFR+yD83uck=;
	b=u5UcOtZdlmz4ngQQK14et6gEEOPk8PMGi8RHUJ2gj2O+ruo9mt512s+sjB2IjQwKGkIr
	 MP4salLJdGoZIRW/92fH7fWSf1GadCUoFnhV1APGG4VqOxHt9sOTYpNWh7tQ4+wYrDP4b
	 jMkaa8yM8SOXG6KKDN3/tELDhSxSk9Cc5C0hAfC6MpFPDMj+wwg7WtzK/1PSJ5WWLCsKH
	 UucI5SXQh1IvLCZeCwv/6OfcWmt4c9mwuRqkbnMjniSDKozV5w8MLABmbvcxJl/hivw+p
	 4Xk8B+Gtav53PwgHx2fGrzm9zV6DcVk7m0RuTBc+JC9UtmeCKsC0PnXNZy07lGA6nhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvnNnBNc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAaDmhvW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AF8606A686
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AF8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvnNnBNc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAaDmhvW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p8IS3068965
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:37:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZP2eHMojbvLgXGnkndB+N23H+ecMA6vZaFR+yD83uck=; b=CvnNnBNc36dIFp1d
	e0+uXBSMbc6j6XQSssQD7dmN2RTdip7l/Y6ZWWBIF77TsZCVLtKU79cnWe8LmPXk
	/6Ipz84tTat14CbxTkkBJm2U9GF9pJqzCe9Zt/PmBNUS4bNnSS+lEeAC3bCiw8n0
	n1JVFblyzsoN5BCdH4ZGW883uz5lNx107Fgp6AsmOkWCcC3eIiesF9h5VSP1rhYI
	8DHy+subm4tjg8kqNa0EnLLB97lhakpPZ08uvcwi670mUoq4U5bfsSOe46bShqqx
	miGDdCDXXsO21DHEQoXafMWOouTOQk67QiT8ibFkb27z5rpXG8VQ8vcbi2P+2tl3
	O2oi5A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6c48b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:37:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso5750649a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436229; x=1799041029; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP2eHMojbvLgXGnkndB+N23H+ecMA6vZaFR+yD83uck=;
        b=aAaDmhvWNvYZF9pAl4gCO0MM0r08j6nMWIphSYZYQw452FcT0i493117gmmKNNaYzm
         Xf5CUJhhQ7gi+tLRFNOFNktI9OPQS74W5FrMVJHDsVOkLbvSTMQClwwB+yO5t3GXY0Cc
         1w8u2MihvRFmX5K7v5s3NoGHEIfQ6Js44oLTfE5KK2++ZQ52l8yhAc5yCWLXc2b4fVpA
         ZtU0vZjk5qgMYogPAFsWi723Qm8BQXr5X9pG3iBDqMQr4fGO9QtivyedAAgSVBpaqoNL
         JNG2ZBIEUX95FB20uw7VqiM9LJSTedH/kjzk7XrkUVrkQubtH85WeBBCUFf17hDL4IFQ
         O/AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436229; x=1799041029;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP2eHMojbvLgXGnkndB+N23H+ecMA6vZaFR+yD83uck=;
        b=nTSQkv9KyIo8s1VHFuXpO8lgXQjJd0NIcP2gki6jquBlLXikTW9fev4ls+YiduNoUg
         aP9S6yVcrGMheYrRtQrdhz1T57C/t550LwQWsWClN2MKsTFbKNWMkEtskVEGMG5RDW04
         cTJxt9rhmEE5a4CauJJaoxyFE3t+GjwpSJRQIdPkdWgaOh4Sulowl3nfDcz/wvtf02AS
         z0qq1Wm9YUAQbEGfVOICHJEx9h5BYyOrdXZ6WM5xvgpONWZR9Df6PGET6Uh4QeoYtaq0
         548QK4Kh3IQZ1cChEyrSOjfLXLNKyLd8tG14JyeAQKnEEjZ5R+gjQIcFH6aByfqa6gY4
         hcnA==
X-Forwarded-Encrypted: i=1; AL+hErF0OXCM+vnEiZ7hbFCdPtvGynauWVR8Laqpgn4ORETnPn00Lr4/2sJFEgWFz/Wp9RGYOxN/Qjzafkz6Ujsk@vger.kernel.org
X-Gm-Message-State: AB4q+uEloDn7M7FdF1yLe7zVHZ4cRvBzgJv2AmWOp8zqMnf15fW/cZkO
	iWlr0tPISTOpXpHpMsS3dl1o4oH298fR/8P09OK0vGzJ2pDEVwc521fnoQvMcIa9YSIgWJ0vHCs
	0YT0V0SZGxjKpB6Ldrvt1rpxR53Py0Wg4vdWWCDxs7zXuHlKXIHkt408fcTNm7sKY5zNj
X-Gm-Gg: AZFdTZdwMjO6fBL2+IarYF4BvWhvcyLBc8mhH3of9BQ3NQdbY6Gxs175ycAnE5P9kWf
	Niv/Ov8jK7WCI43xOQ5IYZtQzghmoJQh2txMX1fsxYVuvDPACeom2Mjv/2A4dQlgfEtIxvmqk5y
	kh0Ys9Uv/P0dfyJZjujxioiCLr40CtQ3mlWloyaXCCBtW9dhHgwKLlRi4fhgEq4ze0tWQ7RL8/F
	DysBYprZmj/MwOQ17BTv4nzVVM6OKyCJ9wIa99Oc4YE1FWxRadUJAzejhCHdaRr7Pvdb8UuRHj6
	9xXLrCKZpeT9rMOi1yT0x0EOtAwUVs2GicASh1OAUxgjFTpiXbJaUzv4f+uIKrEQELDedMOf6mE
	iubgdVzl7tICgKaSj9CmR5j+DW7NtCC4u25sJgzObp97UcI7s5J5nyzT3/HmVYULTAIyFmm0JN+
	cvlrC4N+g+tw5DFBQ=
X-Received: by 2002:a17:90b:4ad0:b0:3b7:e593:a377 with SMTP id 98e67ed59e1d1-3bbbb6b5d2cmr15396038a91.28.1798436229002;
        Sun, 27 Dec 2026 21:37:09 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b7:e593:a377 with SMTP id 98e67ed59e1d1-3bbbb6b5d2cmr15396002a91.28.1798436228426;
        Sun, 27 Dec 2026 21:37:08 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:37:06 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:41 +0530
Subject: [PATCH v5 10/26] accel/qda: Add FastRPC invocation contexts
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
Message-Id: <20261228-qda-v2-v5-10-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=9016;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=J2ZpCzqUwPiWUW2NNYZcykU1ertU2PSNnI15jTw2HWQ=;
 b=5GV5RFALG0PZimIRWMLM+HZjbu+Z3l9/qjdVPpt3aHBTlhczrvqceePPmKxLX5kN/MCirncAd
 8IpFlJcbiPsB6HhSm27YiI3H04pmRcn3KE0BjnyT84Cd3HH17sNsKOE
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: hemroHj0-DH091yZt2qrZvnsHjSilP4k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXzydke1AM34tl
 FTU+FWgj9/lD41zLON/iw1seXPS2m6EHNjv+5DnAEWrvJTQ5pvm5TtQeIb9FTA6HZMfYqRb4qwK
 99EyIjfnZWnR4eaK/Gkrj+b74kV97ls=
X-Proofpoint-GUID: hemroHj0-DH091yZt2qrZvnsHjSilP4k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX7pe6MYsnvxtU
 YV7mzGWJg6/QBN2evIEEh9h+oamVEA9+ja6j0nA9+oUVdJ4KrOcQr66bIBt3ZaV1n7Eo4e3AZK3
 ceVQXqoY96Y4lOVefk0ctQsV6+ZEP7apWumEjufEULIPvXDD8vMEWLu/tNb2hCO1Q3i7zYpwYDR
 rclROzOvcGOXx93NpQ/mQUMyxBNjw0T5Pa9sQF9AiSN5VeyjgiLLVTahcjdixsLDpmHFOZJzMce
 M+P8BXg+I1xa7GYHG+R3WE8xzuUAFKwLZH4eeqTJDleg5PAzRuxJAbELzlNlhs8FuojiRQ1QtNB
 bsoLzP/0MqGkjucnYABPxJmFD4EEH7qQdg20fcrkwK4Pjt2+Xjxtt18OR/eYnjyiX7c8kuky34/
 mJRtGaRkeEZN+b7/lyKm/Fms3jsMrUj53vESIkyjfd5iwLnu4gFzXBtlp9brXtVdIwDkD4owKqb
 ra/EezPJ1DdSjRMnOWQ==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b31f586 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pp-U2aTCg7ZuiRvsgaoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280021

Running something on the DSP means sending it a message and waiting for
the reply. Add the bookkeeping for an invocation that has been sent and
not yet answered, before there is anything to send.

The DSP identifies an invocation by a context value it echoes back in
its response, so each invocation gets an entry in a per-device lookup
table and the entry's index is placed in that value. The index is only 8
bits wide and is reused as soon as its invocation is freed, so a late or
duplicate response could otherwise name an ID that now belongs to a
different invocation and complete it early, with its caller then reading
a buffer the DSP is still writing. To tell the two apart, each context
also carries a sequence number that does not repeat in practice, for the
response handler to check.

An invocation is removed from the table only when its last reference is
dropped, never when its caller gives up waiting, so an ID cannot be
reused while the old invocation can still be found and completed. The
number of invocations in flight on one device is bounded by the size of
the ID space, which also bounds what they can allocate.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/Makefile      |  1 +
 drivers/accel/qda/qda_drv.c     |  4 +++
 drivers/accel/qda/qda_drv.h     |  8 +++++
 drivers/accel/qda/qda_fastrpc.c | 73 +++++++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h | 67 +++++++++++++++++++++++++++++++++++++
 5 files changed, 153 insertions(+)

diff --git a/drivers/accel/qda/Makefile b/drivers/accel/qda/Makefile
index 0996e4ed5798..aee69cd7d150 100644
--- a/drivers/accel/qda/Makefile
+++ b/drivers/accel/qda/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_DRM_ACCEL_QDA)	:= qda.o
 qda-y := \
 	qda_cb.o \
 	qda_drv.o \
+	qda_fastrpc.o \
 	qda_gem.o \
 	qda_ioctl.o \
 	qda_legacy_ops.o \
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 21113deceaad..6955b98e18b0 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -100,6 +100,9 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 
 	INIT_LIST_HEAD(&qdev->cb_devs);
 	mutex_init(&qdev->import_lock);
+	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
+	qdev->ctx_next = 1;
+	atomic64_set(&qdev->ctx_seq, 0);
 
 	return qdev;
 }
@@ -122,6 +125,7 @@ int qda_init_device(struct qda_dev *qdev, int num_cbs)
 void qda_deinit_device(struct qda_dev *qdev)
 {
 	qda_memory_manager_exit(qdev->iommu_mgr);
+	xa_destroy(&qdev->ctx_xa);
 	mutex_destroy(&qdev->import_lock);
 }
 
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 9dc4679e6814..01f79576c84f 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -6,12 +6,14 @@
 #ifndef __QDA_DRV_H__
 #define __QDA_DRV_H__
 
+#include <linux/atomic.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/device.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/rpmsg.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 #include <drm/drm_device.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_file.h>
@@ -97,6 +99,12 @@ struct qda_dev {
 	 * calling file to.
 	 */
 	struct qda_session *importing_session;
+	/** @ctx_xa: Invocations in flight, keyed by context ID */
+	struct xarray ctx_xa;
+	/** @ctx_next: Where the next context ID search starts, under @ctx_xa's lock */
+	u32 ctx_next;
+	/** @ctx_seq: Distinguishes invocations that reuse a context ID */
+	atomic64_t ctx_seq;
 	/** @soc_data: Per-SoC DSP integration parameters */
 	const struct qda_soc_data *soc_data;
 	/**
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
new file mode 100644
index 000000000000..5b1bf6a226fa
--- /dev/null
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/bitfield.h>
+#include <linux/slab.h>
+#include "qda_drv.h"
+#include "qda_fastrpc.h"
+
+/**
+ * qda_fastrpc_context_free() - Release an invocation
+ * @ref: Reference counter embedded in the invocation
+ *
+ * Runs when the last reference goes. The invocation leaves the lookup table
+ * here and not earlier, so that its ID cannot be handed to a new invocation
+ * while this one can still be found and completed.
+ */
+void qda_fastrpc_context_free(struct kref *ref)
+{
+	struct qda_fastrpc_invoke_ctx *ctx =
+		container_of(ref, struct qda_fastrpc_invoke_ctx, refcount);
+
+	xa_erase(&ctx->qdev->ctx_xa, FIELD_GET(QDA_FASTRPC_CTXID_MASK, ctx->ctxid));
+	kfree(ctx);
+}
+
+/**
+ * qda_fastrpc_context_alloc() - Allocate an invocation and give it an ID
+ * @qdev: Device the invocation is issued on
+ *
+ * The caller holds the initial reference and drops it with
+ * qda_fastrpc_context_free().
+ *
+ * The invocation becomes findable in the lookup table here, before anything
+ * is sent to the DSP, so teardown can see an invocation that is still being
+ * prepared. Only the caller's reference exists at that point, which is why
+ * @send_ref_held starts clear: nothing but the send path may drop a
+ * reference on the response handler's behalf.
+ *
+ * Return: The new invocation, or ERR_PTR on failure
+ */
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+	u32 id;
+	int ret;
+
+	ctx = kzalloc_obj(*ctx);
+	if (!ctx)
+		return ERR_PTR(-ENOMEM);
+
+	init_completion(&ctx->work);
+	kref_init(&ctx->refcount);
+	ctx->qdev = qdev;
+	/* Anything but a status the DSP could send, until it answers */
+	ctx->retval = -1;
+
+	/*
+	 * ID 0 is never used, so a zeroed context in a response matches
+	 * nothing. Allocated cyclically, so a busy table does not cost a walk
+	 * of the whole range under the xarray lock.
+	 */
+	ret = xa_alloc_cyclic(&qdev->ctx_xa, &id, ctx, XA_LIMIT(1, QDA_FASTRPC_CTXID_MAX),
+			      &qdev->ctx_next, GFP_KERNEL);
+	if (ret < 0) {
+		kfree(ctx);
+		return ERR_PTR(ret);
+	}
+
+	ctx->ctxid = FIELD_PREP(QDA_FASTRPC_CTXID_MASK, id) |
+		     FIELD_PREP(QDA_FASTRPC_CTXID_SEQ_MASK,
+				(u64)atomic64_inc_return(&qdev->ctx_seq));
+
+	return ctx;
+}
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
new file mode 100644
index 000000000000..b6daf5b44149
--- /dev/null
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_FASTRPC_H__
+#define __QDA_FASTRPC_H__
+
+#include <linux/bits.h>
+#include <linux/completion.h>
+#include <linux/kref.h>
+#include <linux/types.h>
+
+struct qda_dev;
+
+/*
+ * Layout of the context the DSP echoes back in its response:
+ *   [63:16] sequence number
+ *   [15:8]  context ID, the key in the device's lookup table
+ *   [7:0]   reserved for the protection domain, set when the message is built
+ *
+ * The context ID is narrow and is reused as soon as its invocation is freed,
+ * so a late or duplicate response could name an ID that now belongs to a
+ * newer invocation. The sequence number, which never repeats in practice,
+ * lets the response handler tell the two apart.
+ */
+#define QDA_FASTRPC_CTXID_MASK		GENMASK_ULL(15, 8)
+#define QDA_FASTRPC_CTXID_SEQ_MASK	GENMASK_ULL(63, 16)
+#define QDA_FASTRPC_CTXID_MAX		(QDA_FASTRPC_CTXID_MASK >> 8)
+
+/**
+ * struct qda_fastrpc_invoke_ctx - One invocation in flight
+ */
+struct qda_fastrpc_invoke_ctx {
+	/** @qdev: Device the invocation was issued on */
+	struct qda_dev *qdev;
+	/** @ctxid: Wire context with the protection domain bits clear */
+	u64 ctxid;
+	/** @retval: Status the DSP reported, or an error if it never answered */
+	int retval;
+	/** @work: Completed once the DSP has answered */
+	struct completion work;
+	/**
+	 * @refcount: Keeps the invocation alive for everyone who may still
+	 * touch it: the caller and, once a message is sent, the response
+	 * handler.
+	 */
+	struct kref refcount;
+	/**
+	 * @send_ref_held: Whether the reference taken on behalf of the
+	 * response handler is still outstanding.
+	 *
+	 * The caller's reference is taken here, before any message is sent,
+	 * while the response handler's is taken only once the message goes
+	 * out. Both the response handler and the teardown path that fails
+	 * outstanding invocations have to drop that second reference, and
+	 * exactly one of them may do so. Each test-and-clears this flag under
+	 * the xarray lock, so whichever gets there first owns the drop and
+	 * the other leaves it alone.
+	 */
+	bool send_ref_held;
+};
+
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
+void qda_fastrpc_context_free(struct kref *ref);
+
+#endif /* __QDA_FASTRPC_H__ */

-- 
2.34.1

