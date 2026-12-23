Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026358;
	b=zH0VCADTtaddrQmBXHUv6KCKl/e/Yia/Ao6nFxlrb059sS1u+XB3Idr4yxTr8DspLmQt
	 Buze1aqFRQ+94GpW5UDFbOE1FBV7qKc2Q6DVlG/bfxkSpnPlojZr2axajSd3jhAVtzrRS
	 VUCl7DtWyBIy5SOsf68dGJX1GrS25odY8i1up7yiKMuftuIbSF8LWtSsOuwU8uIQy4MNe
	 2MmsSpaJz//+JSFTeFj81piM4WYTQSCyCMUAKpDLhLCU51pur2Kinq4EhLqTDQ8Bux9yo
	 tlLgvNB9qMz+OHkPE4QeH8C9mfXk6mDM5PZIqRLiMkBPV3aYwwzYF9w1WCiv+OivLhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
	b=LPJH532iycUvQRQ9SaEcEpGvLUFWTGLG5ewecHyqybxKOLRjOnTt0KEOu9WLRX/8dEeb
	 qMiDm4EuHZK2hNUp/uH/A+QJCi9lhnK7ae8jQ5NIHFmQxq0xPJPdqqS4wzTiS2giNljAe
	 gZZjmATgAL2xcp7az2jDhA+SJTkTQ6rvfmYqGy+qZvuB7lZJODB1NcpNSdw1KcWrMBku5
	 SBc9Zh8foYCX1Ch6akACK/7KO8LvbW2Na2FKwPvfM9PYpFrqnyR1OAkRRXqAXdqUUMpaq
	 8KFWTREXIX+dJIhEJDOM/sw80l6yIEss5UUaoXdqM2hQYxxicE7gYJT0g1a3hw3R/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A12606A33D
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A12606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so895138f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026357; x=1798631157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=pCSIQ7IQUtPyTazDnzx3fAZj6Nzv4yO0Y49hCWctMScPO1IDA62ueJS/8UK6JQRyVO
         33oTmbFHCzSkltFpSYbRMrsMljx2LlboCqbJcYCIEjuTe5V3rlyzUnBfYY44O3CVf6JL
         Lr3Oxg//TQuiShN8zvgprCZbcThIUmZe7MNzXEasQ0Y0jYXdIRqBks+MrlbLcu+e62iY
         luoCikdGvilo4l3G3GNksmaPGfb4+V/5s7K6mxMKhurwrb+i1fTR93nsFax5iMbDVSF4
         NA28vfNiCNfbIyPfeiBCaWJ7wR7hXqeIagn2bCmHolijm5CoicfR3W2DhTfvHId3o5lI
         DRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026357; x=1798631157;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=h6w5fjyymzguZzCHtwmkj/Z5OBqonORwCn/zsgfq8xncvEuwFqM6CsYixVB2ExFU4f
         hvzGdHUNnfOx20LBGvd9Vn2OM09279QUaseUMTuEDolCGW4XGOvx2qXo8Jfy00G7zb8s
         W1yNrLbNLa2XTaC30OwrqnW7OUChRVLo38b4B8+S18aJsMKEXQTS93rBEfW8CXE/TTDY
         oYgr8uU4sbvcz2/1mf1FyqKk2o9IgVxF2MtRMperOVcKLeGbjBq3Z7esgVkuCnltCZ4X
         8pkPDcOfLFmQta0QfwIsFzxif9YaUzgv8oaTWH5Z4e0Grp++A3xZYpZqCY4wFoZV3GAy
         PmSg==
X-Forwarded-Encrypted: i=1; AL+hErFtvPnqjNc4wj+mCcnIcRQ6kZUE8QIWdau0v7nxZ7gsQPMmenffjb43OrIihdNyAT4h9v5wXhMm9Dy56m7J@vger.kernel.org
X-Gm-Message-State: AB4q+uG7FhNSwyrZmCfOAoXNT3tf02/YdtnCFIi5OQ40IuZgHqFJUMfm
	nX+7gsz8d7N4OSSrm8W1+NLtrh/BnYKRAAYN4WGkCKz/6uDnC8vH84TY
X-Gm-Gg: AZFdTZez5adkSIQaODEbS2Fc08k7oPuP7N2omgx2C+c0cQCu3GUynQDMojWI/JmFast
	QQvcpVFtIbZR99EggGsLuroC0Z5DoUu8EIH8y87fAnZ357jpLEprU2N1GUVm9qwMVc8ooUQ5yel
	M7ye6HbLmYW73vJziE3dMmqNLtqkzSB/a9P4qHu5+a7b/ZRgQDQSf7TB13gnQuBxYEch/Q5ta7F
	cRIj7rxcjlGiUqurFPA4APT0TF21nBzSS2MRducIjZ3fFXxuA3l8q/i3ERYjdfJebu/eBMKr1/W
	cD3LbyFU8u/cRSdE37LOOCJPXVW4I9LTNK5+xL0qMkQB6f+Ph4z7XJYV3wUwSHddek3HvRubMnb
	/0A3KQeAtI64vtLvNujGPG/K8js/QLbbgx4hlVn9JPX1wjnkw39SOZvEiAvw3Z3vQpTr3+UsmLf
	SIoR2oEv3H0r0VjAZVKPrKEnscfmx1AlfTHxSF0m0bi9hE68Q5OjmfqTYaZ0yV3zj9pSfM9dL0W
	yaEao5msopu0Dcfgu9nx7mSJtZ7tyRsaBvyUvyKR3gHWgFu4vBAIPYH2qyryhggF87O/YbvaWCY
	xq9xnguDz4035M2cMp9V6VuQuHe35hQOIlGLRgK0WqB0L85TLxjVkZrnTLq4VAVm7fKpVdALxqu
	bw8uWZO30W7kA/WGIyuU=
X-Received: by 2002:a05:6000:454f:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4effe7c2ff9mr6949104f8f.11.1798026356609;
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm5342558f8f.45.2026.12.23.03.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Wed, 23 Dec 2026 13:44:32 +0200
Message-ID: <e3e6175614d3b51ae83f81de942a016692b6fc32.1798025833.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Fixes: 74ce3e412748 ("usb: typec: ucsi: Optimise ucsi_unregister()")
Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 0ef695cdecea..b76a528b4a45 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2511,18 +2511,15 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
-
-	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+	for (i = 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
 		cancel_work_sync(&ucsi->connector[i].work);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
+	/* Disable notifications, no command waits for one any more */
+	ucsi->ops->async_control(ucsi, cmd);
+
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
 		connector = ucsi->connector;
 		ucsi->connector = NULL;
-- 
2.43.0

