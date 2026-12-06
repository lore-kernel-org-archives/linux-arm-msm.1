Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525330;
	b=Ktgcpvn7fx8vKO4kWqYBHaO5bH7BkiK1M3igpTXkCeMMoSbzuFdxoj0Ym/Apu6VQVPmS
	 +zeVLAmZYMIuKMmo4TwSyHhDJVcnYRuCFF3wQ7yRNcwZaFlBSmMYzaDomGnyzsR+SzKCe
	 rKR/C5sHRooRUbEyqOWlHEDU3XWQX05S9DrYQpsovMCtBmvNvO7Va7N3zzbUnV9fqet+f
	 KXpcwFlmd0r5C9CG7tS2B+nThkpsozr5Ua9x3YCob8ohDFJbpeVRxv4hIG9bUZ2sLiduV
	 Bl9uaHQST+0uUMRgNYStwsEb69OC53RYfxY6S/L2gBsJHJ85UyTMpC+pwp0tLvwZngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
	b=iWvv9hh7bxauBAUqqsdM6OTBtfUsfKdGlat28WbCT35hLFViq2hVg6M9vsSXbkuoxPDT
	 oW3HpyXdf89o513WHyx+ZMuB+XzYcuPpzdUmJg/EcIsdYNbtpGpJSG/P4cUNYv+m5VnVO
	 45ul4GTY4+GwG72Ku6RkwXVXhxrd6VqOagtk/R8GuyBs/42/XrV1Tp0Zsg/B588AuJFqY
	 qFa7wSBNRsRCECzyPd7dGzxZnUfk/aYeRI4O99sf3uXYl15nhWVa3E7vrdNC4wWu8w5R+
	 uIbpQimJIGjzL0/DM32sy+zmvhKS9Fes/VtEoRgQVz8fMZPiBKk1lPohY7dLdoygyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeLNluKG;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2FF606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 02:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeLNluKG
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so985670a12.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 18:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525329; x=1797130129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=zeLNluKGSSfkMToijwVeOT2bH8y7qIm/POpoZPAnfxhEfrZJQ1PPm0cVhhcJq4BCW+
         vjC+o/MF5sWvIqG3vKwf4WxlswRyXIHMylBkVeATTphanXmO9ORdP8ahBAY9+lG6KKNA
         ALKqylDYFwEkk7fPHnd1+HYukMkYRPjXItA+vRNHkOw90KNcG8oeVR+UtyLPa6NIhKH7
         gSKlFUkhONZvnx7p81+4hUaBCvuhduDYacU9UCV5coQXzL5fH8NoX3f6rc9r6eUnBoT2
         yAl1NSWDhF8nuWaAtJx7/4pTFoGxMSoNQRVusi9YIZVJcLaZtDmLgJjRAc8WUgmza0jP
         oWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525329; x=1797130129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=T34aRB122dvdRmIwmaakM4xv2ha+PHVkfSSU8kd0ED+RNczsDYW7GPo3K2ZeHiL46V
         N3o43pyNdJOmTJBY8I5K2CAV/pEHrqiVCgeYgCj/3w3lDaBEpWrYTiI35X7gBRfZwOmH
         xc6+JlV8ARdLUon8EOfwT5cSGfluDFkD6q7gbk0Ak32v8EkSa5Spb3dDFBCkH6Lu48GX
         AxAQ/kuKFqL96kSjsOlJdCzbRm2rWUiF//Aze5/rDw1RmTFL2op+dKbyYcQVG7JAAzl0
         ipi+tc9X30NLDhwqE5Tb+RZ8C04NCBEqv0N5aQQ4klPQzUCv0QaZOuzdNulcpsfQmaT2
         HbMA==
X-Forwarded-Encrypted: i=1; AL+hErGmMdIwCyo7+CHKrdz8PNEuObOrQ1HfLAkQSqEXgdlAJgF98MgCRE3+j4K7bTWAECFcfQ9XVYbfpMlVjrxE@vger.kernel.org
X-Gm-Message-State: APuU4Z9moD7zaH+452XfKvw6jXhtRWuLphdlUG2lcfsmTnCEh329OjQa
	yoyO9s3pRV4yynHD635zoQ7QnYRW5V1aRMe8KDp0W35PZfOTq1RPqOGB
X-Gm-Gg: AZFdTZcm4HGTTZWN4qOhxgw7gWiGcddQh4tZgRLg9k826Zz1Z1KdogTmQQyZYCKaQ0s
	s10GnjCSp2v1YPyyDa+IC8tKP9rUrOqQ7C/1iZNOXhQ/H+Q6d07p1DBzbRc8gchsoLWZC8/imba
	j7kzQdV823l6lazfEyALhpEmtgbQ8boTkw+XKCV3Cb6nNumKWYe1zrt1fV3ki0iuVSHtX2fz+ck
	tvH05wX3OncVa8Kerb6wjgm3Xrq3L6LmHwnHjXf2a6XfOdN/EWAPWPmI35tqcqCuaw+B5KKcWfy
	aIQM4z9DcwvkceBKu7Lu7IZ5xZgu5cI+q3p/yaQ9ta0H793Lyxe960EVhKldX/C+E8480T0/qAv
	HjR3PRrFX6g+Luf97t+FMaHqIbgP/xyMN7zU2dum03kJQFeOgqiJXNiXXSnu6kRWVpY53+XPzXb
	IW/bDfxHMtkuiAk/CXFZFYPHY9CL/WnpCYiJOoFH6VleZKGK6g+oxZ+ru9NhsAQlMN4qmqSt+gn
	wAI5ay6nzZH72aHISDW/FMsIauYtdHw5DKObTUa+mqMBrZgkbW0UcaFHhdK6z+MS2DpAXPRbQX7
	MIh4z6kbYgvCY5lITYio+wpjsdpRjzQUfxtbFD4Ay3zNyhRYH0nEL4gHjQDvbErPfpQDF3HTx5W
	SlQ==
X-Received: by 2002:a05:6a20:431b:b0:3eb:4b16:1afb with SMTP id adf61e73a8af0-4156241af35mr6976789637.56.1796525329430;
        Sat, 05 Dec 2026 18:48:49 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 10:48:32 +0800
Message-ID: <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

component_match_add_release() transfers ownership of compare_data to the
component core so the release callback can drop it when the match list is
destroyed.

If __component_match_add() fails to allocate the match list or grow its
match array, no entry is recorded and the release callback is never run.
Later add calls after matchptr already holds an ERR_PTR have the same
problem, because callers batch matches through void helpers and have no
return value to act on.

The stored ERR_PTR can also be passed to component_master_add_with_match(),
which dereferences match->num before returning an error.

Release the compare data on add failure and make
component_master_add_with_match() return the stored error when it receives
an ERR_PTR match list.

Fixes: ce657b1cddf1 ("component: add support for releasing match data")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 drivers/base/component.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/component.c b/drivers/base/component.c
index 655d68deb5..6b84ce9581 100644
--- a/drivers/base/component.c
+++ b/drivers/base/component.c
@@ -356,6 +356,14 @@ static void devm_component_match_release(struct device *parent, void *res)
 	kfree(match->compare);
 }
 
+static void component_match_release(struct device *parent,
+				    void (*release)(struct device *, void *),
+				    void *compare_data)
+{
+	if (release)
+		release(parent, compare_data);
+}
+
 static int component_match_realloc(struct component_match *match, size_t num)
 {
 	struct component_match_array *new;
@@ -387,13 +395,16 @@ static void __component_match_add(struct device *parent,
 {
 	struct component_match *match = *matchptr;
 
-	if (IS_ERR(match))
+	if (IS_ERR(match)) {
+		component_match_release(parent, release, compare_data);
 		return;
+	}
 
 	if (!match) {
 		match = devres_alloc(devm_component_match_release,
 				     sizeof(*match), GFP_KERNEL);
 		if (!match) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(-ENOMEM);
 			return;
 		}
@@ -409,6 +420,7 @@ static void __component_match_add(struct device *parent,
 
 		ret = component_match_realloc(match, new_size);
 		if (ret) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(ret);
 			return;
 		}
@@ -516,6 +528,9 @@ int component_master_add_with_match(struct device *parent,
 	struct aggregate_device *adev;
 	int ret;
 
+	if (IS_ERR(match))
+		return PTR_ERR(match);
+
 	/* Reallocate the match array for its true size */
 	ret = component_match_realloc(match, match->num);
 	if (ret)
-- 
2.54.0 (Apple Git-157)

