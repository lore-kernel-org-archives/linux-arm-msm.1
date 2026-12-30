Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600830;
	b=ws0ZA6i878wJVLTUtMeMYDRYj7fDiB8KW12zwWCs7rLNxX7Gm6h0fmvH41JDKpEV2YsN
	 p5wTPgHFPhxh87pND1U7JlBniI2t4h/YCecZcDJey8Tx4JqX4fIHYJiqWCOGF+a6eUsVW
	 HbBNtkKDaM9g2yALEHh7IcbpBS6YYLs/Ro5eaku5KL3Aoe4pFBZkINw0wqqHwkBMXaS9p
	 PtAsnZNDZkLic1agRgmtRJ3FAHCdWp8/VwMj0s6TEkePwww73srzhnZWAMRJJiU7RedBF
	 NbCRh7i5Ayz/Eu/W6cu3IMZmfakmgopN62LBguUc9rBQs0Z9O6/B6Fb06eW0zCY1BEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vm7oG5boMzf6HDvIPpfCyXBKbyGhcjbzJWJa74eW47w=;
	b=ueDg9CdkIUYvt4RhjwwIKZG2w/QUZQfmR6W54kcNMkc32+gG5qwq3/XoFndSlq9shIIq
	 npdMQoN5Vw3tfVW80u//pDpvv4M41AUwfM2mHXIWUpY0GE3elI9YXzZNurD1bgf+GvEKF
	 ViYyNHR1qJMNrloI667wb9AYT8w86PzPEAxLrVA1l6owp5Ag0JCkMERCnMDGjKhcHvii3
	 vQ6MijcLRD2yof+AJ3H78fGwSqS52voD56Lze6g/qBiOEUo9HPWI1GDGWIPPWJwj9n/9v
	 4JS52TGgj+DP24ogUUp/zFf9rSDBx4cPOetqe4Nv43xMsl1u08G0DPumTBMR6gE3SAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpyPJQRy;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8907A606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8907A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpyPJQRy
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso4624270b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600830; x=1799205630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vm7oG5boMzf6HDvIPpfCyXBKbyGhcjbzJWJa74eW47w=;
        b=VpyPJQRyGzCD9OAXZtYPO2BwHwZ3cFnMsVKdkHHk/MqQ5JQ/8iAesySCZKl6n1mgxW
         QbLsydT4298DaITyG/W+BefLmIjYZ2yKulA+vpxsnkX9btbS0HCOy6rAXeVopsMhKzlZ
         Twq4fzGZDPXAKIjHiFLmkrWJ8vEd2vGj9KI/wA0Z2O7p+bs4ZBvg/wU0yTuVhD1bDOIe
         GrEf1x+PhmAVL7HwsizMs0T0EzLefk+OrmXjbzcBoMaEOQGeuuAz4920gjP1bm13yTYh
         kxLUA7+fLMa//LAiHyk3lyoK+shOCoxTDr4f/umfTzlL+lKpy/Xi+TW8TMStyOIvH/5e
         t2BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600830; x=1799205630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vm7oG5boMzf6HDvIPpfCyXBKbyGhcjbzJWJa74eW47w=;
        b=OUs/9Bf7pyJ7SppNKzAJOEHnEvFM9+eOxbMvQS8x42QVh1HXqRzmUMB/JR7eXlLJk2
         E9fJnmBQFBg2+kPeScKI/DAjQoyUZjf0TN3aEQAfIJqQlieKYpE8NV2W1B6jGyS/HnTr
         kr0gGlAUX+DRsITKIp2g1Lobym/GobkMGcLuYdG2oKn49lGG3mcbCVlIrkMN9+GUQlIw
         seNIaH1zpjWFdHct2PsQ/6qd9C6KBp4w8D8uFGj9E2nb/l0dhx3yaY8PFSqg5wRBrjbY
         y+STSlog2VvwHqutKWgPCa+H8ctXtH/r1MrjJ87TvwjjWwrofI39vrQ1RnJa+OLh2e3H
         SZxA==
X-Gm-Message-State: AB4q+uEhE07rZeDfWyu6/Eifme33QmtS0JiWsDfEwH5XVir6BSybnAyX
	b3rUKVP2E+V0kL18TYdmGeX04bR5qjNoHuDJakMO9Q4WlkARWx1dCRSY
X-Gm-Gg: AZFdTZfdbWDMkLjWzW/Bn0l+GUM4qlgiDrMMpTNFUfl9UUCGGgt7ztFgvP9TDPJV23E
	qaMCSN18XBjzjcWU0MUdzABU97JlrNYV1Va0Rqrvv86m75Pvv4EAuMcB55CowW/nxhET0V0Hmn3
	FNx00XW7vBa3kypb2NGn09D0w/4pl8EB3QUypgX+O9Mj4e6nrI0528NPUYtuD2QEZqhwsck3c4a
	/FXPQQOcsgCL5BoWE5qJ9BnNdIbFw9inwX3Vs7pgabrE7/5nCCsE9Bc5B9A/6YPHknoj2n7UaNj
	H1Tn2PqOX9z+ilI1GDa5ACsN+1B0sPhql+TcziAalPcIyHMuQKp1VPRdwojZu0clvbU+s5XOOd/
	mFwA0B0jdpducMFgBq0HFK8AooMXaZyPIz0F5tm2hqvtS8Y7/+2N3gqJH7n5zj2JTxIMOQPox2c
	NNJqdHnuPfl3n/+DxYW0bkfWsussBsyWNolc/PWFUCsZqp5NYZuTU+3Jv/j1JSd28tv97sW8N1k
	EmrJVB7WDafY6OBwF9ivKApbRU6HmOWGajX+GKFt7jsEN4g5+Yoi17EMozug+MRLSU6feVfyfeT
	bdj6l0+qBGHZWHxTgvLimOMCkmzbeX7lTB7kjDEXDkGe6DB798OoujRCjnjWQyPQ3bs9c1DEf4X
	K
X-Received: by 2002:a05:6a00:2999:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8f274d79171mr20381355b3a.25.1798600829632;
        Tue, 29 Dec 2026 19:20:29 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm23470978b3a.30.2026.12.29.19.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:20:29 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	abelvesa@kernel.org
Subject: [PATCH] soc: qcom: qmi: Stop the receive work before using the socket
Date: Wed, 30 Dec 2026 11:20:25 +0800
Message-Id: <20261230032025.357762-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

qmi_handle_release() reads qmi->sock without holding qmi->sock_lock,
and this data read also happens before cancelling the qmi's data
ready work as done in qmi_data_ready_work(). This can lead to a race
on qmi->sock, where qmi_data_ready_work() might have already released
and reset the sock, while qmi_handle_release() uses the old sock.
When the name service resets, that work replaces the socket:

  CPU0                         CPU1
  qmi_handle_release()         qmi_data_ready_work()
  sock = qmi->sock
                                    qmi_handle_net_reset()
                                      mutex_lock(&qmi->sock_lock);
                                      sock_release(qmi->sock)
                                      qmi->sock = NULL
                                      mutex_unlock(&qmi->sock_lock);
  sock->sk->sk_user_data = NULL
  -> <use after free>
  cancel_work_sync(&qmi->work)
  sock_release(sock)
  -> double release

This patch cancels the work first before accessing the internal qmi->sock.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 3830d0771ef6 ("soc: qcom: Introduce QMI helpers")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/soc/qcom/qmi_interface.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/qmi_interface.c b/drivers/soc/qcom/qmi_interface.c
--- a/drivers/soc/qcom/qmi_interface.c
+++ b/drivers/soc/qcom/qmi_interface.c
@@ -686,11 +686,13 @@ EXPORT_SYMBOL_GPL(qmi_handle_init);
  */
 void qmi_handle_release(struct qmi_handle *qmi)
 {
-	struct socket *sock = qmi->sock;
 	struct qmi_service *svc, *tmp;
+	struct socket *sock;

+	/* Cancel the data ready work first before accessing qmi->sock */
+	cancel_work_sync(&qmi->work);
+	sock = qmi->sock;
 	sock->sk->sk_user_data = NULL;
-	cancel_work_sync(&qmi->work);

 	qmi_recv_del_server(qmi, -1, -1);


--
2.46.0
