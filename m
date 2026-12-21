Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816232;
	b=WcNuKTERWD28NuKNI0H9BLi20d1PTCzeoG54seU9e2dQewOM6T8AABLTy6iJRUfJ+3/y
	 4L3WCLJzwv7IzlAegYX35TyMPjX8Ae2oOesJrg8Ip2Vb+u5FI9z9BtYtyN79+OgvbbWfu
	 dvPeGvJKUz6A7KD0U13cVnMPLpF9RalsXL6MZHU3lRVHjHli3h7C1b5xj3a7YVH9Duc15
	 btVY13y/YpuhOYkv7/h6lOBa/LWzjab5lJlaIFv4RppflTDv0pcn7+6rPyE0b/KVc8fue
	 NZ7H57ifOYskaNfue1A1YG+RDppbGkFyYIqAwhZDSOU7tXbqYhHwT2HatZ1gYKGhNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
	b=LUedp5gbmb1/TMfqAmzllEpaLGVGGi3wyloSRUsGwI2AnrlG+gmnMCkMeKbGJN8GegSu
	 vKcERgz7/SwhR+otHFu898I2bLyrqfF0ASUkgYhAvBt3gAnZ2znBQET3mPj1FtlM1liIW
	 5GjZEkmu7vmapvq9d2LnBhk91ikk7YLDW1x4ug3v7GLK/5wKayuEE5lVbTp2uFe41xggl
	 pja9a5Dw/DcKYEKFmuDhJPjAvfuWaPcAviOSroxi2h5AidwBcktcfZmERXf1mQNIpyz3x
	 UB5uAhS6rl+NOonfow4Hcv3Dnl1aBE3nPqIQFezQ2QsaV64fWe8FxdOLxh0x4c2eJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMisrIyr;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5470A606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5470A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMisrIyr
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9247e3a4c23so7625776d6.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 17:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816230; x=1798421030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
        b=ZMisrIyrXX27lNm5kgs6AJ4zoC+yKl2W2cpJXgazJVVYcVz/9NZQher/vu31SnLIpV
         5eBvRShN0Rgain05U0hIhygCWrGtHxkkOdCBf/F1bIhyBeGOLiCa8mdCy+Z4gmUdQKlr
         7SQg9SoZsQGBTXIBM1DY4iDf2w9Xnx3ve0RfSRm8Wqu1xXjUJ3hBxbrjJLB5dY3mXP43
         YN3cGBYaQS0l2KximfJVjmhQ8X6MAEpU7k8jplu3ezJooDqR/ESm0s+MjhWyAe1lGSC4
         VuNdq9J024dGP/jDcpBlHt//Hxo/EjOglTWG5VEMDCmv9q01IRSzoBB0H4IiCQAsdHU1
         25wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816230; x=1798421030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4NU17JMV68mN+3v9n6TTwipE+deMbDc/vwdcRZsfLoo=;
        b=YxCURuNEa5/uKudE4nx1x0T2dKhKCuWll+mwiEzke8PcM/QGajA8T7Begic2j/7T7j
         IE40raJqnlMxT8GXzdChrSXQB5tHm1ezp9fyGRHqv4wk+k9/+y57kCrVWeG1h4L7Jfv1
         bzpUYh1LwQ/wOTTPaJSIMRIdr74tUqHRjktnyyz1akPjzTyfqEOoeFi+Mur4DfZGPylv
         V+GvhKxWeh5Gir/EdBmtDcloUvyblp7+vLgSVPfF8yCOhuvgnJ2ApLsTz5cuKwMyhA4S
         mTiaIn90X2rP8HC/3IttezJJu0P/Q5fcKEIuWp7Qr2n9wVVUtRdQMmXK0yJXi2gRF27K
         keZg==
X-Gm-Message-State: AB4q+uGcGvN25dfpSiCqVxnkLTPoMfhJY7VM044lWJnCn4its7AZqU8u
	pCXe80jPpocxtqlJDIgi8eYKeLJLITWWo9bcPe1f8KKCmUBQMDhBrlc3GxanKw==
X-Gm-Gg: AZFdTZdLIQyMz6lx1mTPyLHWp30Sq6trW3jx1WdpumItkCvhwh58XsVsDRznmkBeJLc
	VPj5ObmNkwEh+6Eci8zEAS7tfIxSJQtGktGExW8PdNO8MOEkHDJkkgN2TfJWpji9I6iQJPiNsoI
	67x/tJ4k0OvqwqQpWE486/5YBc93TKr7Tbhxri1DwatsfNMgF+uJn6q1IG0AXg/uh3vV6jB+j3p
	tvVfArzUUDhPZNANhMCU9cZFKtfVliVgvxCyNQTA7oqugD86xXwVLUt50OCEVErx58kpWyH9Kfn
	+oqBgQ/s671AyPFeVe5syZSISJgbdJHftbXqvoJh7I3A/YCOYDrz908P5W7H8JMp7F99msKAaSR
	/OuH3kxzJ+c/RqL1kYaNsUIMpzI1GsVDRZ5qCWAypJ1VXXEP0c2veAKp9FDPbA5gIQqL4Km4nh/
	PGSm9fUamGfI7D/vcOyUUS3rGi+KBOWak1k5PSHRLgt0+tlOFLuDtF1A0Bp1EQ2x464cAquMlWJ
	WEm3D5Gbf/W/lqxQdi16rObwrayAyc6KFFbw9eMjPuiniXkvsA8N0mFUvTqlpcF84gHQfe9uLji
	fVfw3a9S/ql3IYBGURmQjywLpvbAC4/iV4FSztPl0JzkFKBjvifxS4INMV42Ig76cVZmzEd3h9h
	Qb5pZ0+NYbxAP8E70gQTd0ms7lXo96LF++68i2MNRWw4F0o5hDdw=
X-Received: by 2002:a05:6214:3202:b0:924:948e:9dcd with SMTP id 6a1803df08f44-924948eaaf0mr9695486d6.31.1797816230475;
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/5] slimbus: qcom-ngd-ctrl: Cancel ngd_up_work before removing the NGD
Date: Mon, 21 Dec 2026 01:23:34 +0000
Message-ID: <20261221012340.24138-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

ngd_up_work is never cancelled, so qcom_slim_ngd_up_worker() can still
run after qcom_slim_ngd_ctrl_remove() has removed the NGD device, which
frees ctrl->ngd, and after ctrl itself or the module is gone. The probe
error path also removes the NGD device before releasing the PDR handle,
so a PDR callback can still run against it.

Cancel the work once the notifiers are unregistered. In the probe error
path, release the PDR handle and cancel the work before removing the
NGD device.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Fixes: 2a9d50e9ea40 ("slimbus: qcom-ngd-ctrl: Register callbacks after creating the ngd")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index bfd7084c8..1f07d49bd 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1758,7 +1758,11 @@ static int qcom_slim_ngd_ctrl_probe(struct platform_device *pdev)
 	return 0;
 
 err_unregister_ngd:
+	/* PDR callbacks may already be running and use the NGD */
+	pdr_handle_release(ctrl->pdr);
+	cancel_work_sync(&ctrl->ngd_up_work);
 	qcom_slim_ngd_unregister(ctrl);
+	goto err_destroy_mwq;
 err_pdr_release:
 	pdr_handle_release(ctrl->pdr);
 err_destroy_mwq:
@@ -1773,6 +1777,7 @@ static void qcom_slim_ngd_ctrl_remove(struct platform_device *pdev)
 
 	pdr_handle_release(ctrl->pdr);
 	qcom_unregister_ssr_notifier(ctrl->notifier, &ctrl->nb);
+	cancel_work_sync(&ctrl->ngd_up_work);
 
 	qcom_slim_ngd_unregister(ctrl);
 
-- 
2.34.1

