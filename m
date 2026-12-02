Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255222;
	b=Pvu7bv0aHJT02wFh7TR4sohmdOwwz+E3vxEwv4SujILdYc/cjZ4EjGqeFK4h8ZGPeouZ
	 Iwjh+FqxzXSsb31drhZn1PgqYtmtuW74b3KN+kCZHOq5r2AHSpnAIz8I0JAwR0oVtOYSG
	 OAOssBhoMgFMh03bRQk7mfNyla3kj/qybnQrbMOUZSRcRjZ2WBtyGkxsxXObPL5j7e5qB
	 2sxXVWpsYzxElB9ivvL5v/wZ8L3veVtlvgJxe6FJ4eL/t9E1ujgAMrRIgygB4/Zcx6d87
	 s2Gx8aPaLD+ctwaFx4uYCDiW8rQJwaXXtgvXZtU1VaBDdZ1QJ2HyJJta63jSzoQYAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
	b=bZLywsfHmxqvXCyVP61e9f0o+CADwM3rstCxSTaF2c7qHq+frr7BVG2xNqoLAsKcW03B
	 sgQd7gm1iaz0pbtjcmsnT3XUOLZpxDifOTSEEEH6Z5DPYGEJNN5frL34oKbWMoncwOAQ6
	 sROcBEp8WJasl4MVYvgSjV/DCjgAxAkT/szdUrSZVE0e60Z3WtYoQCoJq/gIKC4WOxdVo
	 Ia4f6a27b1MI39PawVA2mL3o5s5nhqxi5t/RISPx8eIV457UX91ZEDf2EKUJHdtKtdk+q
	 i4wm10CcwzgArTR9O22tg40VDY+NWD7+Xpk0B1Ptyvjt/tj7JQDxVD66bCxQyIdNolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLL25ZWz;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD7F606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD7F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLL25ZWz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6347580f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255220; x=1796860020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
        b=QLL25ZWzAgYIjKINJOux9p7eXU+Klt5w2aYD+xNOpD+THoWsTtOXAAVvLvvuNys4Wm
         Qch9uMCPkJRU7WVicWUjbcxv/+KWRybcD72zC5giGD7b4uAnFccKs2hg2dsIly68b321
         Hmkv+KIjKLhaE7ppmYesbS4SOtEHUSrpMS4WXwyeM6ccUMQPU4jTV39zeyxngqP+6qaK
         Fu/udFNREXYQRh5f2x/xiV1M6/X/jLnNrWzxybpaO+XPnvYMQbyDRM2tVZYmUPzN0bi/
         CyUv+1l/Vw9qnOgRi9tlstglsAa5zWSDVO5Sj7NhQC3jC2tE691MeCecwSVW0UYBzMUJ
         KhRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255220; x=1796860020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
        b=ZYw07TdQpVDB8s8fgHOalwoXIQ5aFRV/hgqFWUSNsqkFTxZ10PjH9MJ8MiX1lZE/OW
         84ykQGJlH+xTlm78vbzl5lyUYTQzIs7iZffS2XHBGnd8rUNXpwt/CJDsrjf0aN4iVQsd
         NyXK36DgMLUaXo254AmKVFMiBIGvNIHpFNgfcpGZ7iW9w+jSfVc+kMLZ0srS10NX41PO
         XLWXOYHZDTUcVjgqDwQHxzupTjQJKye7dSHnaPo1vUQf02ppUWrmmpSbiY7VHLCO1vAp
         XsbVc+KGuWYC/KfngwhZvi3y73iHeDaszfeK/clUiqT7vIW8XUDdd/lMQADqVOrgmpYA
         d5Bg==
X-Forwarded-Encrypted: i=1; AL+hErF8Re9Qg0ruZCADKVg0dz3HlAQFHYP4csSMOSzWs6cnn2gzg5iOvfLunK9p9vtoZr5EHpHltnH0nE9I8VKg@vger.kernel.org
X-Gm-Message-State: APuU4Z+5UrM/qRaPsSaQIHAVUdEhVyrssPWVCdPd5M5iP6uo5jHPrg4y
	+Uxm/AA1AsDb1db9AiFPmaTu1nWQ+L7mR0uT9HAaLZAatQEv1CqJQww=
X-Gm-Gg: AZFdTZeg+eC0/qFnF3dtbvYk1JnYjs6vC+IymozTMjOcdeqyPym1nOgbl+qIzbVR5M/
	lOXF6D0SSwKCnGsd1IKr2SwuJnu7t2c9Acg7ww/UZFNHeD1nQ9IHb55YHIYigFMGjpq6HpTvnDC
	i6WztmPskAFzQgGdbxrcwKVMzSOqGgKN7lLV8eWd479xtgFf4fIM9A54md9Mi4Gf/2OcoaS79ly
	4jXgvh2qku/NOLUqnamNov4jvBuqHdEaI9c0MeExPxyPPbnnTQzv5DAafLkiMWR99cENdRPaYqG
	kjMOGYKwPS35pcCSe+OKWS9e+c7iUen4pqFEq5UPDJQrfMr/lZcTucu7Kvi53DSGTanJ7EpwBWl
	MD/WXgN1xePsUdoOY1DRzwqPzkKMrOWmLZLK7MGdrhJpbmPTY4n1GeHlzEalwJjHhlekH6nY5Y+
	uF/pchIlinblbQCWYDKZt2y609JbGzdLnwKwqB6dJ2+QVSFlpRsarlorBoTLw0ZSUbU33k1jbow
	IoJR3TVrWe0qJzcH87wRrFNNfo9hh1FytP/upH6Ub7vjtcivQdd+iPyC7XVwnv6erjqk2q0x6ky
	GFZp+S/lDZ0Fu+XxrUSI4w3KoeQpu2eugQlWwcS//MQqXrG3z63I20dMkcLyFyghXjlzoj3ZtL8
	w3YmbbZOcctLV609ombVAX/mASm6EPrwVZ87K
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr68098986f8f.55.1796255220122;
        Wed, 02 Dec 2026 15:47:00 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:59 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 05/11] drm/msm/dp: avoid synchronous runtime PM put from HPD IRQ thread
Date: Thu,  3 Dec 2026 00:46:34 +0100
Message-Id: <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_pm_runtime_suspend() calls disable_irq(dp->irq). When
msm_dp_hpd_unplug_handle() or msm_dp_bridge_hpd_notify() executes from
msm_dp_display_irq_thread() (i.e. inside dp->irq's own threaded IRQ
handler) and drops the last runtime PM reference via
pm_runtime_put_sync(), runtime suspend runs synchronously on the IRQ
thread and deadlocks in disable_irq(dp->irq) waiting for the currently
executing IRQ thread to finish.

Use asynchronous pm_runtime_put() in msm_dp_hpd_unplug_handle() and
msm_dp_bridge_hpd_notify().

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index d522b7d254b4..1b179596d796 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -495,7 +495,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 			dp->link->sink_count);
 
 	if (dp->plugged) {
-		pm_runtime_put_sync(&pdev->dev);
+		pm_runtime_put(&pdev->dev);
 		dp->plugged = false;
 	}
 
@@ -1633,5 +1633,5 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		msm_dp_hpd_unplug_handle(dp);
 	}
 
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+	pm_runtime_put(&msm_dp_display->pdev->dev);
 }
-- 
2.25.1

