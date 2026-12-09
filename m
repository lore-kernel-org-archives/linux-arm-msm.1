Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844076;
	b=Pce2dBFYmQy9EX7kdDa1fvxhyD3ChR1cMXBgIA47WuG+5W+EMQ4voUH0nzoPUmr5SMEA
	 R4lPMQuO9DaxUsmPaF70S84y0hxEZZqP68hSspSI48ss0tdCmJ4kUL6MiojSKPSr0ejc4
	 T/R9TDwLjbHpNsOotCGGc9nDnCQwD7K0S9n3sCy4GlSLI9uJVbmWBqAN5aC8rKThi1V7P
	 M82Q+qC1MWJ2xWCUTX4Bje/inMIsrUo/yepHtIRvb7ownnHEpprKmnn8eftwBqQkrKUvd
	 023D6s3vIa8Br72ojGnqTX6PWNpOm3bC/Np4988scJBWmQIwjcIh6ydmrfNCV/+l3mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
	b=WbIC7E7t4ABxHev1l3T68GpVNNBANUL51UJ4RTOwnoCP49QdWs/va7a0aXuYCLhMYpQU
	 /PmpPnh1kPnWeJszwzFiUfQzgcuh1S37p8TPBWF/ksTVcrkoHIXfzBwrBBELRBteR/Dx4
	 M5sV5+33Wu6nxZOvbeceBS04VBLXz8KWKXM+CKjcJRqg6ZuSPh+0QX6OGDKQrL62AU44T
	 hKn81LrGw1M9DmdV/WXueltDenmvI1lcwFSt15F6co1u3yi1OlSvROY762SQM6jxC31Wy
	 ebAYMTHCbBztT5lYtH1fu3dw3vCsqRovL+q2Xt0J0/3kgDkmwEyN3uZ6SYOVUGG2OjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXwJbyT7;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74A9606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74A9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXwJbyT7
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da564d9f2so1665204d50.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844075; x=1797448875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
        b=wXwJbyT7t8Dq49rQiEYqobnsfb5k011096rA/0B0wxTNWHgJRBkT9ZPWcaG01EtJLJ
         GrpOOtTlNUdxNznCBjqtDT673ETcjDOIra996LkIZPhj/NXXvJxxuieHhcgkrReMdVRI
         PDyVqXUiz1PGMSJZM6YRmgX/SWSE3Zdwwmubm5UkqsO8JMNVUSSUGrDuQlHObMvfAx4+
         qb6w8C/drAbutFjoYq5L1mHQH9YGLU7bTWhRAhn3OeFVpChKGH1Cj1l2NhScNL14oHVw
         1xU1pUn0zykbrPkWoXc8+zR16mC/uFY2uMWS0TyE9Wcz+BXuTa37LCmR91EjwpVvy29/
         iobg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844075; x=1797448875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
        b=s7aEJNvNUCRhuLfxwT7t4arNrNC94nz6GFeXM62pKxRI9cY4OR818TZAgLJ1F+9USB
         TFVliYTNUWkD0fMRTL09Do+BryX9K0es3RJZFynbnXfG05agTYhrTja4oSrXMe2CI5br
         5xzJc0riMyaCExoeec6Nx+AELTco17QJATzjdXfNnrAFQ9cseX9lpf1iLi+AIqaGMcat
         TeAqUMxvTE6rexHvEQ/hVociWDo4P2kU3tFIYKkZUzyhrEVGUqxkyIvYW8AiEVaPXWZI
         0ZAj5U3EFvDPbv4oKCc4nEsgSFRxpoSSUL/LHor+5lBHToVcte3f5/S0lNFy2LZD1nPz
         UmAw==
X-Forwarded-Encrypted: i=1; AL+hErHvYHgsLIg5+yBfiuJL6YI40A1Lhlbli/I6Ninqd0/OCL4hTagLyLNpPGXe8GQD2KUOmJhM2wuiZZFdyBZB@vger.kernel.org
X-Gm-Message-State: APuU4Z8RtiTBnDzAnQrviDahNHUT6KakoWkeHm5ajg8CD6HX4/DxxNEN
	rPmW9RURkH4M0ljfGp9rwHEMx51zAdlk9AE8EBPBq65PZp1+27JHhjVX
X-Gm-Gg: AZFdTZd6/Wk9xrxKg+xcSkOcgk8PDikYR+MewyKyy8G7XmWPgJnN281ElFoxmCaIUCl
	X840w/FeGWusWyaYjCVxZL6z0oprzL33OLAOsYR8fZPJnr6ipyScZS+6/4kJUH4DNtVss5IphAT
	t2wgJ8kpLo3GydeUWAVncByITogt+Yo0IMlecA8TUtkexYBR58Aof9jUjzfE9o1nYI1m+hwhQrR
	OZNoEVVGJRgrwHprQHIzFVm5Z8SRFouk5d9PEKFsgtk4RLtWqQYOPe1htkOqtcsZhlkk0x75G4d
	n7bgpSTJEtHfSbF1Y1PlpgJ9hKCVkxRMn6c84ZCqk0ZWknReqoPN5uquWLPtM544bhyZmTP2Twe
	E/sgR4bGkgJbaWwWdzGpikij2rLwF8+7LREG0sGzHMAoAed5vrBF26NDLSt29Prp3UewEQE7ued
	gb9V8z7BxJq43psAbbCypEAIDCSJE+cbbFXN0/clo0TFaDkS/i/aWyhUpIBHTgpz3T9w3s+saHc
	4kl6cgaqvuL93c3mRfVyd4vYAgwZx8sEwDK/+tKZVg+njf4TVBqKs2ZzTIerFF8LMen0QzPmdJs
	Vq99uf4AgjNSXiGvocQhMJrFB7wP40n8DjGSk0Nrh9OHwciaYjvSMqq6ekW7ANI/Oxn9rrbo23F
	lI5YlD3tyhxLlnUYanQpjVtpk6sgjN3B8Y4P9A62gW58AmK3tK9aJFBNcYh8=
X-Received: by 2002:a05:690e:1488:b0:67d:e75f:123e with SMTP id 956f58d0204a3-6802db2be03mr2064768d50.62.1796844074840;
        Wed, 09 Dec 2026 11:21:14 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm1714419d50.4.2026.12.09.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:21:14 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH RFC] firmware: arm_scmi: quirk: Rate limit PERF_LEVEL_SET fast channel writes on X1E80100
Date: Wed,  9 Dec 2026 14:21:11 -0500
Message-ID: <20261209192111.17791-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On X1E80100 the firmware drops a PERF_LEVEL_SET written to the fast
channel shortly after the previous one for the same domain. The domain
then stays at the level of the earlier request, and since the governor's
request has not changed nothing is written again until it does. A cluster
asked for its highest OPP can stay at the lowest one (710400 kHz) for the
whole of a steady load.

The firmware reports no rate limit for the performance domains or their
fast channels, so scmi-cpufreq sets no transition delay and schedutil
runs with a rate limit of 45us.

Measured on a Microsoft Surface Laptop 7 15" with a pinned probe and a
trace of scmi_fc_call: of the samples whose last two level requests were
less than 500us apart, about one in five ran at the lowest OPP although
the last request was for the highest; at 500 to 1000us it was 2%, and
above that 2 in 974. With schedutil's rate limit raised by hand, 35 of
1502 samples were affected at 45us, 1 of 1542 at 500us and 0 of 1322 at
1000us.

Give the PERF_LEVEL_SET fast channel a rate limit of 1000us when the
firmware reports none, so that scmi-cpufreq passes it on as the
transition delay. A firmware that starts to report a limit keeps its own
value.

The measurements were taken, and the patch and this message written,
with an AI coding assistant (Claude Fable 5.2).

Link: https://lore.kernel.org/r/20261208040333.303678-1-felipe.infante.de.castro@gmail.com
Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
---

Notes:
    RFC because the value and the scope are guesses from one machine:
    
     - 1000us is the smallest value I tried that lost no request (500us
       still lost 1 in 1542). Qualcomm may know the real minimum interval.
     - The match is limited to "qcom,x1e80100" because that is the only
       platform I could measure. X1P42100 and others may need it too.
    
    Tested on a Microsoft Surface Laptop 7 15" (X1E80100) with this change on
    a 7.3.6 distribution kernel: the quirk is reported as enabled at boot,
    schedutil's rate_limit_us reads 1000 on all three policies with nothing
    set from userspace, and still does after CPUs 8-11 are taken offline and
    online. A pinned probe in two 60 second passes found 0 of 2029 samples
    running at the lowest OPP while a frequency above 1.5 GHz was reported;
    the same probe found 35 of 1502 on the unpatched kernel.
    
    On next-20261209 it is compile-tested only (arm64 defconfig, W=1, with
    and without CONFIG_ARM_SCMI_QUIRKS); I have not booted linux-next on this
    laptop.

 drivers/firmware/arm/scmi/perf.c   | 19 +++++++++++++++++++
 drivers/firmware/arm/scmi/quirks.c |  3 +++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 23 insertions(+)

diff --git a/drivers/firmware/arm/scmi/perf.c b/drivers/firmware/arm/scmi/perf.c
index 5d8b87573..150bc0865 100644
--- a/drivers/firmware/arm/scmi/perf.c
+++ b/drivers/firmware/arm/scmi/perf.c
@@ -23,6 +23,7 @@
 
 #include "protocols.h"
 #include "notify.h"
+#include "quirks.h"
 
 /* Updated only after ALL the mandatory features for that version are merged */
 #define SCMI_PROTOCOL_SUPPORTED_VERSION		0x40000
@@ -825,6 +826,21 @@ static int scmi_perf_level_limits_notify(const struct scmi_protocol_handle *ph,
 	return ret;
 }
 
+/*
+ * The firmware drops a PERF_LEVEL_SET written to the fast channel shortly
+ * after the previous one, and reports no rate limit for the channel. Requests
+ * less than 500us apart were lost in about one case in five, none at 1000us.
+ */
+#define QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT_US	1000
+
+#define QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT				\
+	({								\
+		if (fc[PERF_FC_LEVEL].set_addr &&			\
+		    !fc[PERF_FC_LEVEL].rate_limit)			\
+			fc[PERF_FC_LEVEL].rate_limit =			\
+				QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT_US;	\
+	})
+
 static void scmi_perf_domain_init_fc(const struct scmi_protocol_handle *ph,
 				     struct perf_dom_info *dom)
 {
@@ -851,6 +867,9 @@ static void scmi_perf_domain_init_fc(const struct scmi_protocol_handle *ph,
 					   &fc[PERF_FC_LEVEL].set_db,
 					   &fc[PERF_FC_LEVEL].rate_limit);
 
+	SCMI_QUIRK(perf_level_set_fc_rate_limit,
+		   QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT);
+
 	if (dom->set_limits)
 		ph->hops->fastchannel_init(ph, PERF_DESCRIBE_FASTCHANNEL,
 					   PERF_LIMITS_SET, 8, dom->id,
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index f07de6b9b..567c09460 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -173,6 +173,8 @@ struct scmi_quirk {
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
+DEFINE_SCMI_QUIRK(perf_level_set_fc_rate_limit, "Qualcomm", NULL, "0x20000-",
+		  "qcom,x1e80100");
 
 /*
  * Quirks Pointers Array
@@ -184,6 +186,7 @@ static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
+	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_set_fc_rate_limit),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index 11b57ffb2..ba6e36fe6 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -49,5 +49,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
 DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
+DECLARE_SCMI_QUIRK(perf_level_set_fc_rate_limit);
 
 #endif /* _SCMI_QUIRKS_H */

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.56.1

