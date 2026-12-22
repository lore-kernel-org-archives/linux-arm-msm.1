Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797915251;
	b=vb18OCAn7dp/quq5h7lHm9lZZliBQFL0Dlm1AsT1kV8eJU1yPXjxy3b5/TtLFuhmFVQ3
	 DQkAQG+gBIzwwPoC/60kqLI980HDs4HUJbdq6yBcZQzxLweaeO0zIRbNk/D5Z8LjIYq+x
	 CvZ16AcHLWCYY70Rfl04g/WVlOOST2hXGYGytn/EyMWi+oufdYAWyKISbLIH9bHeuiOEw
	 ARK9yLou3SmIR7+BOEgG370Ppqx2wJUstAD8+YWTKRTcz/2jNExWMG/Q6mpQOEHw2SVew
	 HFApc+CVZav5Vk6gRLkJWuTV7rSH8ofqXIUf+Ru1f6cCjD5rvgjMqa5Qi9ffwGj0CBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
	b=RUHLIZfuTVAQ1gGueWacTQUFVrfv+MtLRHFfY0UODpLpws8Bjcp9fZ0W0/LRqnAQvX1D
	 aLbYdIfIrYPT2fR61Y4WO83Phif09fVuNKAa5bI164MnF7aDB+RN9fN9a8F2KIBIplvIh
	 EUTa2ZaHLNaxUr3mxcMiPVdioDXJcqMsVx5mwP2GLe8sEoFSvF+WxwlHWNOMiQMuvISIP
	 34P0JZQVP6UBV9gISnNZrZJJrE56zh9tD3XN/9j3OlIZp5D+WH/VW9PanYoiZejZeMyz4
	 sQP8CUVO3Gmc/q4+ARNZgtM+DM+i0gp0uyKqg5ZeRoHrlYdygkX5OBHhocotmg61HxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2es2Ht;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6349606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6349606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2es2Ht
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso376934a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 20:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915249; cv=none;
        d=google.com; s=arc-20260327;
        b=AVemWYmwe8oBNxTa1Wldr/5NKuFq0sFnjyoxkQGr2GifKScD5G1/rVUWmtW1zMi6Uy
         4HmglJx4i+AFBcNy1L+ag/zDU5zsuU5lHDpBp3FfTX5+8cdDK7wraPsa1catK8kKjOFk
         PWc1POmZCh6q+L/I691DH6grbtCB4mzlMfHkmxZ3fzMwRgsjH1bstTmVOzGzf4mVL8F8
         ZF/rojrpinZYZqksBLgSEBpvaSFOBBcLYSYeY040VcluXTm+eOLYPVEsG462fifo9MCL
         lLf9Q948amjL5V7WqDcqRzKtyYy3EZDKKd5E0vav0Lvoe1DuiMHQ45wDuXGxRXLhkaju
         FWAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        fh=g/1ttdscEbLNP930LvoqixMDxv2orPVv8LjWGEGfKOM=;
        b=RDhYv4XWISws9KEpaNjw58fC17tb7audRIKrmg1P0mYXwGXBuQmX5KiWx9dihsVGVD
         9e/fo4thGi7PeF2GUKNZB7nfHkuK/Zqc9zkTa04/PkqBRtd9DONC9F6uZyXZrCd09tJT
         BVS9o9FQ+jNCefiqpPcfkO8qb759zKHRrZw84D9B/BYYcnnujdfsclLnDAbOhzqiMVm7
         03xixDtlVY70JT9jSoo284+8TBDwmbu0RGmRrwVbYqvOe8syHXps+EjdvjkUlRizBzlq
         XJy9cc+CFl2sDJAY35bXqURkdDnm3ULo6u7M4reiLvSSSVf7qAcfgURcVaAlD4uiJevU
         /pSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915249; x=1798520049; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        b=ig2es2Ht6V8ns+cnF7JFe3CvQG1PZ0Gqcyj8T0Iu5WUYcRBsD+OZs3FDn+p6dgOIHL
         3XlAmhtmOulTm7yJ+oW/z16aVGJZojIb3WKrV9jd3vD5c1E6dg9qyeQUNqougLilQ4G3
         lADugdwSOCvCqnDHbJGKxhZPCU7IZNg98YIX8sOwvGV/o3iEaK5Eajwo+byCI8EgM+rR
         3A2lq+v81sY+vnacl14r4t8gsjbh5AYD/g9XWXKxRwsPHoELb1Gd1z2l6z7uutc1QI6R
         EuvUpp+6Y9HnLzVIoh6+9Gus6tBra34QznXoXj4BPO5kZMBHE8Ip1mojTB9MoneUBhn1
         SyYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915249; x=1798520049;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        b=nHNTume9TzUo6pCZXheC1ADikNsnc7rOBEEpEKA7dgqH5aiRU1L+L2TOjLMxHCnN0Z
         4auvXSpEscApOpQt330AiQvPQN/5u7yLKNtRyHqGF/+CkVQV7BPurW5RJ0F6oe15chpo
         HORnd0d6Cmq2ACdeuxkgVdOBqZw2aVXQVLDS8HscOtRO6VxgBfa0wSEwRyiiLglXurYN
         WhGEjrcl3mSHvKxAkTvSUDeUDeUA4YQPc9ytC8xfs/dw5LKhI0qBbdDfGiVni5s7F9DB
         4gbIiEUnoHgo6R4R8kFReh2j0gAFeWVFi0tdpYq/VnO0ddvj3HR4mF8F9SNhtvFYJnia
         YwcA==
X-Forwarded-Encrypted: i=1; AL+hErEhdhBATjM1YejjX5oS3pIQp8/yYX+pLXarzF3KiHhHvKjaTDBR8aGTtL6iIf77rTt1lLYe06gmD+Q/cycq@vger.kernel.org
X-Gm-Message-State: AB4q+uF5J9IqaoyuHc1Fol1HN5vQZEhNQV9ljZve9/4i6+sCzC43KRr3
	JKrbR0vODN9ybsvvEL6n9U6hf5TDBsjV8q054MrKRkP0Uw9MbMskknASJK2lyPljy8gQ9we0WpU
	ErkzhMq+JXUFhqMjBgm/y09WZ61e0gyw=
X-Gm-Gg: AZFdTZeV45EbU/ZIOQa9plMUGBGrpD8HSFWjDmf5K3R6FbkeM8EhNo2ROnDfANT6uur
	6/uPiWLL3a3+uAUPTXjR/0aNSFJatB/9bNaTMbiW5PhoEJzIvTUmbwjfNOMbIeO26yVu7hA/sAo
	yxZYA3R10UtVg4DXKseMBkn+M6w0Qax/7ir73ouXO7nZP2HJ6SL7zfDHzqBApoUeQYVgNrXNeWZ
	acef+synvh/ebth5KAJb2u3rQvabMjLzLA7KoDioU96G9hsDoEwrWWqKuF/9bwyH36gWDkJOo9x
	F6U2454Jd6mqFFCa5PRFFE6YgQ6Xq01WTQk+H6pO+6w8h9XCRSX5xZI+porxhV1bLGSiTMaZPjK
	5xl7SJCYVL5O+j/pNtCvowrM5hbJI8BnhKkPBSOTqG5x3abh+oVY+H4/zj22j7u+AG/o04YqeKY
	EWbvEEqE34RSNjSW+A7jXmtZtMSaRvcOF7yofzhGN5nTz2yadlnnwjzeFlrKmmc8si3DAcTRgui
	0cP5PlghN1fJz53e+V4DKz9U/HWuFtRxfhQbFd6Rzgn9HlAkrKkhb1FiPKpei62sVdkVJueYNDd
	FmvFQQ==
X-Received: by 2002:a05:6402:5c9:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6d300085065mr460919a12.32.1797915248992; Mon, 21 Dec 2026
 20:54:08 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:54:08 -0800
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <20250710-qcom-smgr-v2-0-f6e198b7aa8e@protonmail.com>
References: <20250710-qcom-smgr-v2-0-f6e198b7aa8e@protonmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:54:08 -0800
X-Gm-Features: Aa3M54pLtzRcbzhsFROtvUAVyBUTw1bCi8hszWxOWldnsqZ5C1GUE2svB4A4v48
Message-ID: <CAKtGcbm3F0nSkYSLKWFQUGDzDp38YWZhogJWs4ZBq_-V+uCkUg@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] QRTR bus and Qualcomm Sensor Manager IIO drivers
To: Yassine Oudjana <y.oudjana@protonmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yassine,

I ported the v2 QRTR bus series to v7.3-rc5 for a OnePlus 11 (SM8550) and hit
a sleeping-in-atomic bug in qcom_smd_qrtr_add_device()/del_device().  The
affected functions only exist after the series is applied; mainline still has
the old net/qrtr/smd.c without add_device/del_device.

qcom_smd_qrtr_add_device() and qcom_smd_qrtr_del_device() are called from
qrtr_endpoint_post(), which runs in the GLINK RX interrupt handler with
interrupts disabled.  Both allocate their work item with devm_kzalloc(...,
GFP_KERNEL), which can sleep in that context.  Trimmed trace from the device:

    BUG: sleeping function called from invalid context
    in_atomic(): 1, irqs_disabled(): 1, non_block: 0,
    pid: 0, name: swapper/0
    devm_kmalloc
    qcom_smd_qrtr_add_device
    qrtr_endpoint_post
    qcom_smd_qrtr_callback
    qcom_glink_native_rx
    qcom_glink_smem_intr

The modem firmware on this board restarts every ~13.6 s, so the warning fires
about twice per cycle: 79 reports in 536 s.

Switching those two allocations to GFP_ATOMIC fixes it.  After the change:
0 QRTR BUGs in 392 s.  The modem firmware crash loop (rf_nr5g_instance.c:510)
persists, so that is a separate issue; I am not claiming this fixes it.

The change (measured against v2 rebased to v7.3-rc5, so line numbers may
differ):

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 40fd32f..6b11ef0 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -165,7 +165,7 @@ static int qcom_smd_qrtr_add_device(struct
qrtr_endpoint *parent, unsigned int n
 	struct qrtr_smd_dev *qsdev = container_of(parent, struct qrtr_smd_dev, ep);
 	struct qrtr_new_server *new_server;

-	new_server = devm_kzalloc(qsdev->dev, sizeof(*new_server), GFP_KERNEL);
+	new_server = devm_kzalloc(qsdev->dev, sizeof(*new_server), GFP_ATOMIC);
 	if (!new_server)
 		return -ENOMEM;

@@ -188,7 +188,7 @@ static int qcom_smd_qrtr_del_device(struct
qrtr_endpoint *parent, unsigned int p
 	struct qrtr_smd_dev *qsdev = container_of(parent, struct qrtr_smd_dev, ep);
 	struct qrtr_del_server *del_server;

-	del_server = devm_kzalloc(qsdev->dev, sizeof(*del_server), GFP_KERNEL);
+	del_server = devm_kzalloc(qsdev->dev, sizeof(*del_server), GFP_ATOMIC);
 	if (!del_server)
 		return -ENOMEM;

Is a v3 still planned?  If so, would you like to fold this in, or should I
resend it as a formal patch on top of the series?  I can test a v3 on this
device if you post one.

Separately, the same port also needs a NULL check for ep->add_device and
ep->del_device in qrtr_endpoint_post(): only the SMD endpoint assigns them
(MHI and TUN leave them NULL), and with oops=panic on the cmdline this board
did not boot until the checks were added.  That is a separate, also measured
issue; I can send the small diff separately.

Thanks,
Coldboot48
