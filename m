Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797949;
	b=kzvenOvoJxT76TK0fiUM0l2IN1K5hBKuW4Hn+oECAEYpV7lb3SF9DOtrZI9dIGM3OcHZ
	 1upmsnBEmBA2PZUvaUBnDOVeZ9bdqE1wqmPWAG7WSGgNRNllyDwYmNYWnz8CEpFiAWxTE
	 mJJG76yx8OV8PShErcMqK4ddsTZPd+VtOVpuHNqSqThC/Y7LfCoW9fIUIzDPbSnEpuzKd
	 tRDRqZc8eMKq5H2X6G7QLRB+SI7VYSUWHwwbWtSuWubGcyVmXA8CgxvNvMiaOMKs4jTHm
	 zmZWm7XNR3LWqtDNhyUv+l61HdH20wfENL772CJJ73CfKIHQ3Hea3e7pFJnhNFykiRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4TsGuIiDjPSHIvWEtZ+65pM+Xpj0/Cy6l7xQlGBYtjE=;
	b=2/7Horh6VBi9ZYHlYFrrd9PxUUksKzesaVWp2g6wwX5Hrhsu/GTgr9xMxzfgpDNy3+ac
	 gwBDM1tJVjFrEVG4e5zO5hoC+NFp8K83MjYswlzhtu9dl3lKzBTUBTnxj1YT/jnxG3JNA
	 vpR0Ubs7hfX05kKB4T7hKEeyYNdMsZd+NgA8r/e71u6wLIPGWnuT2GhwYwPqDQ8/8yE8A
	 SgHW0gfswrRxCSMd29/TlGBXZtS6JpRoPfy8T5p+oI3w28xXOZ7y103YQwRO0pfW7tAPB
	 kfZZn3RL61FOMnBISGbuQVPqgoin7lc//CVRrq4syKXzI8nncC+TJy68X1Hkh0a9+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfWjaYly;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eQv+qdyt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28D0606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 06:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfWjaYly;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eQv+qdyt
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xoT73945355
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 06:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4TsGuIiDjPSHIvWEtZ+65p
	M+Xpj0/Cy6l7xQlGBYtjE=; b=GfWjaYlypzpdRI9I716YO+FWYS0a0ndHKKipJC
	Grur/Ndn1pazwldKDLgUKRVIQw/koNjiAtdqX/xNC0vKH2928dyCV5BPrH8q8FQj
	adEq5b4eoR6oZu9FOUE6UDee+nPIwgeBnUAhctfl8lWOw2QTVVwaSYOiEo8/BN73
	NDqiqsnfvzIJicBw85K5oLL16zE3rEy88cCJlV1mxbIONNzt8VVLuoCYK+2NJEaX
	mm39+G8gsd832hhzYSzfPsRe99sLgbXS7macYhQLMPERH5m8CDVyqK5Wez8+SC3B
	ADF26r0NSGp44XGBRS6KJ+HR2+diEUNJ7taKPk2raUqdpVyA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmruhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:32:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so863994a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796797947; x=1797402747; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4TsGuIiDjPSHIvWEtZ+65pM+Xpj0/Cy6l7xQlGBYtjE=;
        b=eQv+qdytgRZex/RL4y5L+AyH6bQ9qcmjVXyac+8GTE2NGAwbaZn54k2cG3pWWmFdpp
         RzhENzfrVDqfjSyN3pTJ4uNDKK2xQEqkBNwEJLIURS0NamVL19AJTAfzUlWUgJQK9y5N
         5XvLY9zgud6GUd+5qhkyrdTfm9ItsooaBX/zGUFxNEonAasouuHnE1vfoscv5OWG29Ki
         tFyzMHsTzior/7ScmXi7j+ocAfpaQkkZMGSYkeFqveaB5qxcIhcY37wGogNTHqSaVj72
         OmCMDopj+4aPJdWZ26kMNwNmw2OsMnYYmVSUI0wo9wOqvgJl4VWoHjaFipm8XDCpRnk8
         L4Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797947; x=1797402747;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4TsGuIiDjPSHIvWEtZ+65pM+Xpj0/Cy6l7xQlGBYtjE=;
        b=kyDObYFAiLJFSe6mGB4Z8fnmolzaLtaBQMh8UWdE9OQZMzeC/Gp7fHnf32x4yUhsbh
         xU3bSc+MG/gBILVYVIDxO42UhorS8Xu0b/DrOhUlW4e/Spac4WAInKvVbiEwKwzVQZ+o
         ExGw+VUpGgWbr8drvyXUoSofSfclXCIdDG7h9uL+x3QME41bbdnfYw01UnFI9mRencj/
         QSR2BkUSoTr1RBvTwDvNgjR6V1K6bLHMDJYfeEVTY9+ZSq4kWANOld/fulZ9RqETLTRl
         FQqwyukIepCnTY6QnURff8eJz5BcVyKb0OQDx/yYvPPQvaiycvxy1aPinUxAMLxWos36
         5sUg==
X-Gm-Message-State: AB4q+uHZcRxRbX7wC6dEmsDNzvsk8o4ueH8a2MREe7wpihKEDmZIiqr+
	6t7lBJ1EYeQbb/IISqxUFG1xk3S3Lr0hshLKpyEZjyQc4fWSRuJLT82jqxyumkNx2fm5RcXqFWa
	q9wvNiwA8iMsW+idI5spexSfZ1rKPTKvTwJuK4ujSj8o/Q9Fl8cui5UyoBT4PPfU7F64P
X-Gm-Gg: AZFdTZftqeY80ibn6xSggpbmMhMt+f37yF9V61JIcZXFArmTgrU8eGvSIDsf7vhPH17
	T/r5qSxn+f1QEOcxloz4UjO0gxceR4NQ3VwNihydiKntNnv+ay9SNXhKHiyIUvhezQnaTMp+qz5
	Ctv6PkynX+RzEHYMWLSVtIzBnY7gSzJFIEUZ22EoMh1pb1OxOyrnnpttVAHz4kbOls+LGMYHFpf
	ChJZY/XpKq+gaXG+EcC3IyoKD7vd/fCX8NjNTrdLm7IPkGkvvEqxbS8LBaqu9WZjXdWM8AMfMbC
	hjY7HotwugZJFvMZN8wAXFXSvnhbPyCdZ9Mu6D9Yw3KUivZkq2kXvEB14ZCUOrELrnLuVIFwrP4
	ism8LukyArKO5Bh5n6Tcck156a+W43RYxzW2BPIgPDhgRhILK+aHnE5rSYT5pxajJhfP5S9HIVV
	TlqUGCgFuo
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b86f5037f8mr2045088a91.60.1796797947105;
        Tue, 08 Dec 2026 22:32:27 -0800 (PST)
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b86f5037f8mr2045053a91.60.1796797946551;
        Tue, 08 Dec 2026 22:32:26 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm627431a91.13.2026.12.08.22.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:32:26 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:02:17 +0530
Subject: [PATCH] rpmsg: glink: Hold back requested intents until the
 endpoint can receive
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
Message-Id: <20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPD1GGsC/x3MQQqEMAwAwK9IzhvQoBb3K8seqsYa1CiNiCD+3
 eJxLnOBcRQ2+GYXRD7EZNWE4pNBN3oNjNInA+VUF5Q7jNtiAcMsOuG4zj22vptQdGfdDV3jiH1
 FRKWDdGyRBznf//e/7wfWN7efbwAAAA==
X-Change-ID: 20261207-rpmsg-glink-hold-back-intents-7972ea522247
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        chris.lew@oss.qualcomm.com, stable@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797943; l=8482;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=m/29T2dJe9mMDJ0u4clXFIKdF5n00aVJ7/kIDF5ZqTw=;
 b=2aYTqHS2VW8rwguYkqw2yeKe/npEtvMRKDaDjgHZHb6/a3l60D9b5UUXmzM2qwWLTAZpPlSr0
 lRUAxWeRlYJDOaqJgZC52lBNiNHlqB7UxjgTc6WAuyW++CA2fJ4C7br
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b18f5fb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=d-bJtCwFpMt7fVYlhKMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: D7oaOGobwA5doQKK5KgPz-T3tOp-hbdg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX0jweM5vOaJQp
 M1LIkhF626DoKn/aljCNOuRw1y1GDPboj9WazsUF+EBHU5eRVP0zbEnkC8bK6MX/t36D9yBr4+d
 0LEtHKPfnnclQG7FfP2c6+3v+U0LUeM=
X-Proofpoint-GUID: D7oaOGobwA5doQKK5KgPz-T3tOp-hbdg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfXyquTQbkb38Jx
 /45wKAF05RNDxyHBY91pHYPsb60DbPE44WcdTRXJU/jTVENpBgLIha2OAqhYnKhipplN3QJHrTs
 nEc5dOeMFDiK/jGH7ird6uOY2yTStM7tGa4AOaqR+YU9Km4QzwFb1K3fwRXjtcFnTLNocedMjR4
 yhKD0tJmrTJ4FDEZVdfP9DBTv/1vXzszbQhCleBt2PxG9gawqwYp95iAZo90IWg7HMoTUZ+CWDC
 hZvS0QkWAbOuJ4q89/cFTo//jrlreuH71bqM8YZ0RF0tblE2fpAD4lORpjopLnaXhnYZyJzASln
 7rQH5KQQxd2+/YclAjvGyZmH8HcL9guGCAh01FCoQuRe9yH33NDKg+ExiHggJmmMmsCIRWdTnhg
 v2Vc944dNkAi0bIhkc/T1qPSiEXUJWyRWufz7DU7xdesWJNE9bG58Bpni9XCKuYa4xEbdpXX4nN
 JIXU6pbM91fnMPOwHyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090022

On X1E80100 the USB Type-C ports are sometimes missing after a warm
reboot. GLINK drops the QRTR HELLO packet from the ADSP before the
IPCRTR receive callback is set, so the QRTR handshake never completes
and no ADSP services are registered. Without them, pmic_glink never
learns that the ADSP charger firmware (msm/adsp/charger_pd) is up, and
never initializes the Type-C ports.

When the remote opens a channel first, qcom_glink_create_ept() sets the
receive callback only after the channel is fully open. Before that, the
remote can ask for an intent (a receive buffer), get one at once, and
send data. qcom_glink_rx_data() then drops the data but still tells the
remote it was received, so it is never resent.

Trace of a failing boot. The packet is marked received 36 us after it
arrives, and qcom_smd_qrtr_probe() runs 0.3 ms later:

  15.141864: qcom_glink_cmd_tx_data: rx remote: lpass
      channel: IPCRTR[4/2] iid: 1 chunk_size: 52 left_size: 0 cont: 0
  15.141900: qcom_glink_cmd_rx_done: tx remote: lpass
      channel: IPCRTR[4/2] iid: 1 reuse: 0

To fix this, keep granting intent requests, but send the intents to
the remote only once the endpoint can receive. For the endpoint that
the rpmsg core creates for a driver, that is after the driver's probe()
returns. For any other endpoint, it is as soon as its callback is set.
Hold the intents back again when the endpoint is destroyed.

Add a mutex, ready_lock, so that a new intent request cannot race with
sending the held intents.

Fixes: 27b9c5b66b23 ("rpmsg: glink: Request for intents when unavailable")
Cc: stable@vger.kernel.org
Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/rpmsg/qcom_glink_native.c | 80 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 79 insertions(+), 1 deletion(-)

diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
index f848ab46161d170ac82d906782ff473d3e63f490..2c9faf4cd0f039789696076077aeaf328bc1e2f1 100644
--- a/drivers/rpmsg/qcom_glink_native.c
+++ b/drivers/rpmsg/qcom_glink_native.c
@@ -69,6 +69,7 @@ struct glink_defer_cmd {
  * @size: size of the original intent (do not modify)
  * @reuse: To mark if the intent can be reused after first use
  * @in_use: To mark if intent is already in use for the channel
+ * @advertised: To mark if intent has been advertised to the remote
  * @offset: next write offset (initially 0)
  * @node:	list node
  */
@@ -78,6 +79,7 @@ struct glink_core_rx_intent {
 	size_t size;
 	bool reuse;
 	bool in_use;
+	bool advertised;
 	u32 offset;
 
 	struct list_head node;
@@ -159,6 +161,8 @@ enum {
  * @intent_req_result: Result of intent request
  * @intent_received: flag indicating that an intent has been received
  * @intent_req_wq: wait queue for intent_req signalling
+ * @ready_lock:	serialises @channel_ready and advertising held back intents
+ * @channel_ready: the endpoint can receive, so intents may be advertised
  */
 struct glink_channel {
 	struct rpmsg_endpoint ept;
@@ -191,6 +195,9 @@ struct glink_channel {
 	int intent_req_result;
 	bool intent_received;
 	wait_queue_head_t intent_req_wq;
+
+	struct mutex ready_lock;
+	bool channel_ready;
 };
 
 #define to_glink_channel(_ept) container_of(_ept, struct glink_channel, ept)
@@ -235,6 +242,7 @@ static struct glink_channel *qcom_glink_alloc_channel(struct qcom_glink *glink,
 	spin_lock_init(&channel->recv_lock);
 	spin_lock_init(&channel->intent_lock);
 	mutex_init(&channel->intent_req_lock);
+	mutex_init(&channel->ready_lock);
 
 	channel->glink = glink;
 	channel->name = kstrdup(name, GFP_KERNEL);
@@ -728,6 +736,21 @@ static int qcom_glink_advertise_intent(struct qcom_glink *glink,
 		__le32 liid;
 	} __packed;
 	struct command cmd;
+	unsigned long flags;
+
+	/*
+	 * Mark the intent before sending it: once the remote has it, the remote
+	 * can use it and it can be freed. With wait set, qcom_glink_tx() only
+	 * fails after abort_tx is set, when the transport is going away and the
+	 * intent will never be used.
+	 */
+	spin_lock_irqsave(&channel->intent_lock, flags);
+	if (intent->advertised) {
+		spin_unlock_irqrestore(&channel->intent_lock, flags);
+		return 0;
+	}
+	intent->advertised = true;
+	spin_unlock_irqrestore(&channel->intent_lock, flags);
 
 	cmd.id = cpu_to_le16(GLINK_CMD_INTENT);
 	cmd.lcid = cpu_to_le16(channel->lcid);
@@ -827,6 +850,29 @@ static void qcom_glink_handle_rx_done(struct qcom_glink *glink,
 	}
 }
 
+/* The endpoint can receive, so advertise the intents held back so far */
+static void qcom_glink_channel_ready(struct qcom_glink *glink,
+				     struct glink_channel *channel)
+{
+	struct glink_core_rx_intent *intent;
+	unsigned long flags;
+	int iid;
+
+	mutex_lock(&channel->ready_lock);
+	channel->channel_ready = true;
+
+	spin_lock_irqsave(&channel->intent_lock, flags);
+	idr_for_each_entry(&channel->liids, intent, iid) {
+		if (!intent->reuse && !intent->advertised) {
+			spin_unlock_irqrestore(&channel->intent_lock, flags);
+			qcom_glink_advertise_intent(glink, channel, intent);
+			spin_lock_irqsave(&channel->intent_lock, flags);
+		}
+	}
+	spin_unlock_irqrestore(&channel->intent_lock, flags);
+	mutex_unlock(&channel->ready_lock);
+}
+
 /**
  * qcom_glink_handle_intent_req() - Receive a request for rx_intent
  *					    from remote side
@@ -857,9 +903,18 @@ static void qcom_glink_handle_intent_req(struct qcom_glink *glink,
 		return;
 	}
 
+	/*
+	 * Data sent before the endpoint can receive would be acked and
+	 * dropped, so until then grant the request but hold the intent back.
+	 * ready_lock keeps qcom_glink_channel_ready() from advertising the new
+	 * intent, which the remote could then consume and free, while it is
+	 * still used here.
+	 */
+	mutex_lock(&channel->ready_lock);
 	intent = qcom_glink_alloc_intent(glink, channel, size, false);
-	if (intent)
+	if (intent && channel->channel_ready)
 		qcom_glink_advertise_intent(glink, channel, intent);
+	mutex_unlock(&channel->ready_lock);
 
 	qcom_glink_send_intent_req_ack(glink, channel, !!intent);
 }
@@ -1323,6 +1378,7 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 									chinfo)
 {
 	struct glink_channel *parent = to_glink_channel(rpdev->ept);
+	const struct rpmsg_driver *rpdrv = NULL;
 	struct glink_channel *channel;
 	struct qcom_glink *glink = parent->glink;
 	struct rpmsg_endpoint *ept;
@@ -1354,6 +1410,16 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 	ept->priv = priv;
 	ept->ops = &glink_endpoint_ops;
 
+	/*
+	 * rpmsg_dev_probe() calls announce_create() after the driver's probe(),
+	 * but only for the endpoint it creates for a driver with a callback.
+	 * Any other endpoint can receive now.
+	 */
+	if (rpdev->dev.driver)
+		rpdrv = to_rpmsg_driver(rpdev->dev.driver);
+	if (parent != channel || !rpdrv || !rpdrv->callback)
+		qcom_glink_channel_ready(glink, channel);
+
 	return ept;
 }
 
@@ -1373,6 +1439,9 @@ static int qcom_glink_announce_create(struct rpmsg_device *rpdev)
 	if (glink->intentless || !completion_done(&channel->open_ack))
 		return 0;
 
+	/* The driver's probe() has returned, so its callback can take data */
+	qcom_glink_channel_ready(glink, channel);
+
 	prop = of_find_property(np, "qcom,intents", NULL);
 	if (prop) {
 		val = prop->value;
@@ -1414,9 +1483,18 @@ static void qcom_glink_destroy_ept(struct rpmsg_endpoint *ept)
 	struct qcom_glink *glink = channel->glink;
 	unsigned long flags;
 
+	/*
+	 * Hold intents back again, in case the channel is opened again. Do it
+	 * before clearing the callback, so that no new intent is offered to an
+	 * endpoint that can no longer receive.
+	 */
+	mutex_lock(&channel->ready_lock);
+	channel->channel_ready = false;
+
 	spin_lock_irqsave(&channel->recv_lock, flags);
 	channel->ept.cb = NULL;
 	spin_unlock_irqrestore(&channel->recv_lock, flags);
+	mutex_unlock(&channel->ready_lock);
 
 	qcom_glink_send_close_req(glink, channel);
 }

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-rpmsg-glink-hold-back-intents-7972ea522247

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

