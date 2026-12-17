Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518551;
	b=TFCVgBl5sXyplVPZHadFjeNTc1GZgyKF0mUutjQt9x1h7ZfTowzKD4TjJnWO/InP8Abw
	 htVf89uEijM4fBXgscPETxce6y2j7rMclBa05s8EnfKfNhBUF8Mu0b3TYWvbNwAUmTl4M
	 FtS8sxCZN78DdoWlP/XqV/vJcXiQZN0vJh4dRfO4u/Q2VcCdTau9AmU5bs4ddt7t2TXem
	 GkOUhHR6Lwz8o+PCEKf8iNL89KuO7CbFXGdZdFu1l73NsSC5POTwpA5TtGRNKOtGONRnR
	 6eHVclyGHq1Drd6DZm5BaeLT8370q0V4ex4zIFnmGN+W52tiQuFbWDU9GL/ZD1k8/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jlRTvC7Km4SLCNSwrajznK9Vo4sioKQrGleRN59z3Qg=;
	b=l9lJ0AuQioYdUeauJfwiqj8YRBcBJo+lcKsU5Zwh749fglFT3P6uxNHoa8oibCyBH5N/
	 fD4iggl8NeUFSdeueJcryv+Uo5uUQYJEHX7m2gL6U1k+qtckIJEl/QKdABkgUpFhiHX3o
	 b6e1jnBrNhlFYZycwNE0a4M4GV3fSQFuASSERMRyX400omxm7YGek6eDmegb1TlgldPF/
	 FLUVpXJDk6jYA/S1+HsPf4b+rk1hbLWjnXRQZFiiUio6aHDXP8FRfWy3Hc9CJUx75PLqQ
	 SNOA/Rth2u0gY9LwQwMHAMvH46GmaNVOs1vFTbigVD76GwKLDzH5sHvp5zdpv6ll5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udDLG7ia;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB910606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB910606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udDLG7ia
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c565de2a18so236364e87.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518549; x=1798123349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jlRTvC7Km4SLCNSwrajznK9Vo4sioKQrGleRN59z3Qg=;
        b=udDLG7iaZEmMYvjzrz7az2QqEOCW5+tBMI0cXZrMxJDOILPvBx/O6RD3CzgBPgX12i
         alG30HhIA6wtoJNv8atLZeohx1FcTIt3+3ykxuhkAsecD5h1R3sYaj+WojZzY9KDqT40
         KH6PzNBr9V8AJ2yLvbi5XCfnrZyxwYYC2+PlfQAGi7LCFJCN9loRbfn/djFBryyUBoyn
         nlonVf3169X+yPwgDDI8VMPzw8oLijwVEMTG89AvfDYyycIXZS1bK7TC4o17z9r8Att3
         DJaRHWwoGk5ggI93ZxxuS43qgYKRD47IQNmgovZBkbC2UDci/5JqZAYNn+h1biYyiQGY
         bfQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518549; x=1798123349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jlRTvC7Km4SLCNSwrajznK9Vo4sioKQrGleRN59z3Qg=;
        b=SXx/+2PobsafYRK6zUnD1aKjXziYxOFVdw0m1yRDOKlkFayoptvhV7Ky1hYV3wU1Rs
         XOsilDy/yLvZaZG7MFTOYKP22QQJfE2rw6xi2m4tZ/lkiXpxieEs6MDKzw/0KOc13HAq
         YcTkrbkQnRu1t+SC4lHC7yl/Ex+XifFQgoZK0I+0i4zJpezBCyTdX6de73hC933s7iVG
         0atjO5chDLfjOvPwbWpZE9QzaguSyG9FBqpJvtwTQQrFj65/QNEhgMfv212WBFw+sqhc
         lVTpzV6SQU4NKl05kcWVjwFdVgeYalHbSj8iqZhhrPYWwQcZOiA5dHFA7ioRS3xfclw5
         I8Rg==
X-Forwarded-Encrypted: i=1; AL+hErHXLjWwbHXyGaiDXBv3+GKCNLWc7uokFdPcjpEh+PSCg8Ju4Q7fzqqJcDo9ZFukKaVs/zjQbuSD0fJ32n82@vger.kernel.org
X-Gm-Message-State: AB4q+uGBdaBDrXiWoCmdNa8adtrL+StxMtLL9DwCLBkRMZbeurA1oTdj
	cU6mMhZDr7dYHZSJYKK+B+wLuAMRX2jTvN0kaLcF5Wjkh+NP1oc0jTcW
X-Gm-Gg: AZFdTZft2zsgP241dJA9Jf+rga0QSxfCJep2FXc9UjzUBzg4Lq/Hn4G7H73ni6Unsyp
	ic48TnGndA8tfTeah7NycqeZdtjHr74zPW2cVyX2y+hHuC0FpYPSRvi/TVGxYKZ4bgIW10fLZqj
	OluZyM3XmGzYGz3Eh/A6m73mQUea6f5vIcebGEPXk2ccZlhuY20CTZeu6T2Yj6ea9/9rjNpa/mc
	swOkfS7fq5A8ONAEDwnOS9h8KOp+KfivYgT+dac7lEnfrNIhUrYfxjHTbevp9xxUHGS2i1jXyUX
	hGw635vUFmuIc34qNYfThHSxs6U0YNoqDFmV23puceyMOy96w7nZon2lDa9hwCQDdGp5WkC41df
	+yDWHZvkGEbi2QsdryG3wpdXRXsZuQvn5qO1+2gKkDCBGOxLS/BT7jVb5rLNttKJTXeJRuWptac
	9bHf7BTB0zJqyPJXB+wAgdHyOV9xB9OpQNHczP8bH8yRkQc2eQFHnTmfbN1UZ3V29e77yok6pGE
	kK2Y4R/BP/945soueZJnHj8pPip2ihpTZXIrEaLTAyfW81M8nahjwr75EahxWgciienpgFcShbX
	Cb5nlRWifItUj17yHe/JFezxJ7KGQKBkBJCzr3m0WAmqnjf+wP/fDjLLsaGZBMFTfxjl09WLmyr
	YSzCj8LLM6md/gmcsPK3Venn9U4tJf1GM341rDdCYa1Vze6lb0CkW0GSnGEfIvuG48Gn94/xQQW
	Lfw1Se1fGHD09WaxthpOZjPkwlzqekzU3+WRF+p7JPA4fQHYwrQ/Nl
X-Received: by 2002:a05:6512:10d3:b0:5c5:4c6b:fce3 with SMTP id 2adb3069b0e04-5c55ac7bab7mr650424e87.10.1797518548778;
        Thu, 17 Dec 2026 06:42:28 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c557fc4314sm450690e87.65.2026.12.17.06.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:42:28 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Stephan Gerhold <stephan.gerhold@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Thu, 17 Dec 2026 16:42:23 +0200
Message-ID: <20261217144223.1402454-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

qcom_glink_create_ept() opens the channel first and sets the endpoint
callback only after that. The remote can send data as soon as it has
our open-ack, but the callback is set only when qcom_glink_create_ept()
runs again after its wait for the remote's open-ack.
qcom_glink_rx_data() drops every packet that arrives before that,
without any message.

This breaks qrtr-smd when it is loaded on demand. The modem sends its
QRTR HELLO right after the channel is open. If the HELLO is dropped, the
modem never learns about our services and crashes 40 seconds later. On
a Redmi Note 5 Pro (sdm636) it happened on 1 of 20 boots:

  16.874579  we send the open-ack and our open request
  16.874846  the modem's open-ack arrives
  16.875049  the HELLO arrives, ept.cb is still NULL, dropped
  16.875062  qcom_glink_create_ept() returns
  56.881829  qcom-q6v5-mss: fatal error without message

Set up the endpoint before we send the open-ack, both when the remote
opened the channel and when we did. If opening fails, clear the
endpoint again, so that it is as it was before the call. SMD already
does things in this order.

The callback can now run before the driver's probe. That could already
happen in the short time between create_ept() and probe, and it is
normal on SMD. Of the drivers that use GLINK channels, qrtr-smd,
fastrpc, qcom_sysmon, rpmsg_char and rpmsg_wwan_ctrl handle it.
pmic_glink, pmic_pdcharger_ulog, apr/gpr, smd-rpm and qcom_glink_ssr
don't, but as far as I know their remotes only send something after
we have asked for it, so nothing reaches them before probe. No GLINK
remote is known to offer an rpmsg-tty channel.

qrtr-smd can also drop a packet that arrives during its probe; that is
fixed in a separate patch.

Fixes: b4f8e52b89f6 ("rpmsg: Introduce Qualcomm RPM glink driver")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Changes in v2:
- clear the whole endpoint when opening fails, not only the callback
  (found by the review at sashiko.dev)
- rebased on rpmsg-next

v1: https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/

The review's other point, packets that rpmsg_char gets during a failed
open, is covered by e4a3ce840f78 ("rpmsg: char: Drop messages that
arrive while the device is closed").

The same HELLO can also be lost in qrtr-smd while it probes. That fix,
"net: qrtr: smd: hold packets that arrive before probe has finished",
was applied to net-next:
https://lore.kernel.org/r/20261210112606.345505-1-gabin278@gmail.com/
The two patches don't depend on each other.

Tested on a Redmi Note 5 Pro (sdm636), 7.3-based kernel, qrtr-smd
loaded by udev when the modem opens IPCRTR. A kprobe counted packets
that qcom_glink_rx_data() got for a channel without a callback: 0 in
114 boots with v1. Without it, 1 of 20 normal boots lost the HELLO
this way (the trace above). With v1 but without the qrtr-smd fix, the
HELLO was still lost later, in qrtr-smd: 9 of 16 boots with udevd held
off its CPU during probe (test only), 4 of 4 with a 50 ms delay in
probe. With both patches: 0 of 52 boots bad. With Stephan Gerhold's
qrtr-smd fix instead and without this patch, 1 of 5 boots with udevd
held off its CPU still lost the HELLO in GLINK.
With v2: 0 such packets in 12 boots. With the open made to fail after
the open-ack (test only), v1 sent a second CLOSE on remove, v2 none.

Not tested: a full mainline kernel. GLINK only on sdm636 (the modem
and ADSP edges).

Who is affected: this window needs the channel's driver to be probed
from udev while the remote sends right away, as qrtr-smd and the modem
do when qrtr-smd is a module and the modem opens the first IPCRTR
channel. With the ADSP booting by itself, the ADSP opened IPCRTR 1.5 s
before the modem on all 13 boots; qrtr-smd was loaded for the ADSP's
channel and the modem's channel was probed later in the GLINK worker.
The ADSP sent its HELLO about 42 ms after it opened IPCRTR, long after
qcom_glink_create_ept() had returned (8-16 ms).

 drivers/rpmsg/qcom_glink_native.c | 60 ++++++++++++++++++++++++-------
 1 file changed, 48 insertions(+), 12 deletions(-)

diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
index 55793fc18293..33c67208dd6d 100644
--- a/drivers/rpmsg/qcom_glink_native.c
+++ b/drivers/rpmsg/qcom_glink_native.c
@@ -1241,9 +1241,46 @@ void qcom_glink_native_rx(struct qcom_glink *glink)
 }
 EXPORT_SYMBOL(qcom_glink_native_rx);
 
+/*
+ * The remote may send data on the channel once it has received our
+ * open-ack, possibly before qcom_glink_create_ept() has returned. Set up
+ * the endpoint before the open-ack is sent, so that such a packet is not
+ * dropped for lack of a callback.
+ */
+static void qcom_glink_set_ept(struct glink_channel *channel,
+			       struct rpmsg_device *rpdev,
+			       rpmsg_rx_cb_t cb, void *priv)
+{
+	struct rpmsg_endpoint *ept = &channel->ept;
+	unsigned long flags;
+
+	spin_lock_irqsave(&channel->recv_lock, flags);
+	ept->rpdev = rpdev;
+	ept->cb = cb;
+	ept->priv = priv;
+	ept->ops = &glink_endpoint_ops;
+	spin_unlock_irqrestore(&channel->recv_lock, flags);
+}
+
+/* Undo qcom_glink_set_ept() when opening the channel fails */
+static void qcom_glink_clear_ept(struct glink_channel *channel)
+{
+	struct rpmsg_endpoint *ept = &channel->ept;
+	unsigned long flags;
+
+	spin_lock_irqsave(&channel->recv_lock, flags);
+	ept->rpdev = NULL;
+	ept->cb = NULL;
+	ept->priv = NULL;
+	ept->ops = NULL;
+	spin_unlock_irqrestore(&channel->recv_lock, flags);
+}
+
 /* Locally initiated rpmsg_create_ept */
 static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
-						     const char *name)
+						     const char *name,
+						     struct rpmsg_device *rpdev,
+						     rpmsg_rx_cb_t cb, void *priv)
 {
 	struct glink_channel *channel;
 	int ret;
@@ -1265,6 +1302,7 @@ static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
 	if (!ret)
 		goto err_timeout;
 
+	qcom_glink_set_ept(channel, rpdev, cb, priv);
 	qcom_glink_send_open_ack(glink, channel);
 
 	return channel;
@@ -1286,10 +1324,13 @@ static struct glink_channel *qcom_glink_create_local(struct qcom_glink *glink,
 
 /* Remote initiated rpmsg_create_ept */
 static int qcom_glink_create_remote(struct qcom_glink *glink,
-				    struct glink_channel *channel)
+				    struct glink_channel *channel,
+				    struct rpmsg_device *rpdev,
+				    rpmsg_rx_cb_t cb, void *priv)
 {
 	int ret;
 
+	qcom_glink_set_ept(channel, rpdev, cb, priv);
 	qcom_glink_send_open_ack(glink, channel);
 
 	ret = qcom_glink_send_open_req(glink, channel);
@@ -1305,6 +1346,8 @@ static int qcom_glink_create_remote(struct qcom_glink *glink,
 	return 0;
 
 close_link:
+	qcom_glink_clear_ept(channel);
+
 	/*
 	 * Send a close request to "undo" our open-ack. The close-ack will
 	 * release qcom_glink_send_open_req() reference and the last reference
@@ -1325,7 +1368,6 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 	struct glink_channel *parent = to_glink_channel(rpdev->ept);
 	struct glink_channel *channel;
 	struct qcom_glink *glink = parent->glink;
-	struct rpmsg_endpoint *ept;
 	const char *name = chinfo.name;
 	int cid;
 	int ret;
@@ -1339,22 +1381,16 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 	spin_unlock_irqrestore(&glink->idr_lock, flags);
 
 	if (!channel) {
-		channel = qcom_glink_create_local(glink, name);
+		channel = qcom_glink_create_local(glink, name, rpdev, cb, priv);
 		if (IS_ERR(channel))
 			return NULL;
 	} else {
-		ret = qcom_glink_create_remote(glink, channel);
+		ret = qcom_glink_create_remote(glink, channel, rpdev, cb, priv);
 		if (ret)
 			return NULL;
 	}
 
-	ept = &channel->ept;
-	ept->rpdev = rpdev;
-	ept->cb = cb;
-	ept->priv = priv;
-	ept->ops = &glink_endpoint_ops;
-
-	return ept;
+	return &channel->ept;
 }
 
 static int qcom_glink_announce_create(struct rpmsg_device *rpdev)

base-commit: e4a3ce840f78363d281bf1ff4da1961b63b58bd1
-- 
2.53.0

