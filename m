Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026611;
	b=iBH7u1WNL0KF31CjHsfzbn/sAJmq2WY+fqihaneP9q2dd5OiyujnlyFbNk5i1hGma8SS
	 8gOH26J/ixvxRgv7TNEbbzgQYjdWt9yO226Qk90rVvSM4lrTFBcPJ3Gm6d95cnq5LE3z2
	 E9XoX4U4I821HLcm/gmyWCIN+Uei6bG+Bf5C9I9lrmgxIQzrHUBr74HW2mMUre/MrTRnJ
	 vuIHtkk1kXBJot8xeaicP6J4JgBJEKRn3ye/S3iAk4ZPW2A4PZQ7d73CtquoCD4KCRSya
	 n6OWYyGFKxa+M/TppJ/Nnot8lSZjK7s9sMFLhbcwvSVkOoZBKCGw2THzdOYz8s5zkaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
	b=5Vb+kE6lMVH1gKFx8lx8PE1zOpeYrXWE6wKnHNY3VExQp+nAvzhn2n9sfS6oBKqaREJv
	 r7fJI3SE9dvWoTUe3LAV165iQfHOWAmlq/9X+pV7pJZWOSO+CIQ56AP9O0loqsACOJL91
	 eyr8m009RQ1/ZWIoNayb5VorCy8jvF0J2LmAcB1TwIVlU1eHiqNmlCDVwuPFIvBcuTXoX
	 hv6/6BQyoZWjpeMkeGIBEsMuzH4YB65dFTDZrrphHj/Da8kmSGDSP1/OZYvzB0K8ghtVE
	 hZz9Mbrh6t+6SUBW5iCr6Dl+JlQc9SAgDHw29AuuxK1Obrt73ahBD73V8jSSWB9S9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=farTmnvL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EC7606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=farTmnvL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1002089f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026609; x=1798631409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
        b=farTmnvLRPlC/CSjQW3hkIhpSh3/31cJ08TK/h5XdQOdepL8jzzfQxancy+W1ucK5J
         PzPM0M/dFGECckJJ8wf4fY7NH3heItwdoFoT1aakCewl3ky46H2JIu6eMvcLJE8VmD2x
         DOxf8ma3dYUJpy9kRlqZjFChXG5aL53JYirjhg4lxbcWK8vlJLfvf/Aaarxg5OMnTMTm
         tEOhFtUY2bxUprBhbKGkmVCCMcKJxpt41XssvVjAPLsHeG9kxTDk19h5+pgYrmS5MjRV
         714MhNkZPJRutzPhuRM+ZH/e2jdmJ94sWUfEHDy0jQuxldt2xuSp2s+RuI6gkzS74jtI
         jyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026609; x=1798631409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
        b=CokbM23EhL+N2sk72U3BMZTG0G3ZqmUsPCCF/v56iysIhQDRwVSjW4XsTSpwr/jop8
         s8/OWhTUpIme8jL8+UwcWkpF5xVj0t3ZjfMhQ8dYcN/klPKR428JqnMbnELXMOzEEkHp
         aFWf5HXcVwgynBGhOeJMSzptjGdyyJQZ9FvZ7+PDsX1WzKAeq78l5b6YmH9rT1e2Sx/t
         lp9hCdoW7p521V6F0qJpTWHO/HFFWShmnJFHR6Uz18L5jO2L0ZWKdINs+qslzzEaOB9j
         ZSAsChAZyj0/HfdSKJCM1IQhnu4Y1sP+HwE74MHo5lkn7ourZilRS9A2JrHQFdjbzG2O
         TLNw==
X-Forwarded-Encrypted: i=1; AL+hErE2OkHB/g0woSuzUygSuDzKNqIzplb66WuchEl8gnaDXBNA2Rc/QWtNuIDa8xoa93kHbK4Ls9vLTnjdYc4K@vger.kernel.org
X-Gm-Message-State: AB4q+uEmIPOxwKYvDUbWj6eE4zHysW803aru+Mm1zx8wpYJYeKTdkMS+
	aXn2RREq0yx6lu2YEz4M1K5Hnghmbv6MQiAkx2UvbVXVRbdQ/PEwgY1e
X-Gm-Gg: AZFdTZf8OHijBjkH8hIQ7IZmdQe8SWp4N98QNKr79tplVD8q9TjPcn5aVH1dHoR02VP
	Gq7H7NYkeT0+B2w+Y42agsrpEdS1Yx9IolypbrOhg3rM3FG6hwXDiHqTVFH/Rp0IzqVLt/mIVu2
	qja98gazvJDXgJAxoIHi7pZLTsViPQTeqW+OK8dZW5NGR4SblrOS1AYNVp4KfiQYPudh00ZXeMI
	rExDofsWMaM1ac7Q2siGDItGs4Eulti7I5ThatuVLAioJ+TLc/VLFdZW689mn3pZNXpRrK9GR6+
	E9izDk5kO9cH9rFKKdIsY5DpljvwOpqlji95KFS6+bLdjWJGvavwTR7b71Ob+yBEDaeX8ufIq+w
	ZlCGGZQoaEynDH3Cj7I4ON+PKbFj/DuNVxa0q/jgEIcfU5LA/WmfG9CiRq593ClLLT+Tz3mwwNM
	qX4aREbTLND/qUKkd2U0iOF+x/i9ah/fkcbULifKaLZvIHvMdyRxDaZxjj2FIsKFZYKS8tikkdq
	eFmXpo6GHlsmEowB1S+CRERpV4xzqgvdNBgO+o42HOEON0BNGwdly5Z4/l06lh5mtKhk+drS5wR
	wT20hgWl3/viZMnwjj6R5k6y0Owaye2hkc0WZMi2QmuBxpKhwIuVdfhBW/pK91HzmZv+1pVF8YB
	QzpguyHHKUr254Fvn4zUm4KP6DcKUv0c3ybo8H+v3
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4effe8b891emr9772798f8f.52.1798026609162;
        Wed, 23 Dec 2026 03:50:09 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13500982f8f.48.2026.12.23.03.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:50:08 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] usb: typec: ucsi: Free the canceled partner tasks on unregister
Date: Wed, 23 Dec 2026 13:49:25 +0200
Message-ID: <fcab8cb90c8a6213339f1dcd52bb81e2eb134f73.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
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

ucsi_unregister_port() queues the delayed partner tasks again without a
delay, only for them to find that the partner is gone and free
themselves before destroy_workqueue() returns.

Free the canceled tasks directly. No functional change, but the teardown
no longer needs the workqueue to make progress, which it will not while
the system is suspended once the workqueue is freezable.

Cc: stable@vger.kernel.org # needed by the next patch
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
Applies on top of commit a57cb14de70a ("usb: typec: ucsi: Fix deadlock
between port unregistration and DP altmode work"), which is also tagged
for stable.

 drivers/usb/typec/ucsi/ucsi.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index b76a528b4a45..2164bf854c3b 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2037,19 +2037,18 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 
 static void ucsi_unregister_port(struct ucsi_connector *con)
 {
-	struct ucsi_work *uwork;
+	struct ucsi_work *uwork, *tmp;
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
 		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
-		/*
-		 * queue delayed items immediately so they can execute
-		 * and free themselves before the wq is destroyed
-		 */
-		list_for_each_entry(uwork, &con->partner_tasks, node) {
-			if (cancel_delayed_work(&uwork->work))
-				queue_delayed_work(con->wq, &uwork->work, 0);
+		/* Tasks that are already running free themselves */
+		list_for_each_entry_safe(uwork, tmp, &con->partner_tasks, node) {
+			if (cancel_delayed_work(&uwork->work)) {
+				list_del(&uwork->node);
+				kfree(uwork);
+			}
 		}
 		mutex_unlock(&con->lock);
 
-- 
2.43.0

