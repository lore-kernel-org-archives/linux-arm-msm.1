Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389125;
	b=m1/t9v024j3j+jYABlwNYjLCTd9+6suA1+0OCFIPjb0Ev+38tVp6vtpwBsOwOltcd5nr
	 kHQ96GJH0XxD+gNJI7G/ASs2vHufF05UWh2MRv1SzHhfJQ9rtl6Q+wwqV64ZmSYMUuYqi
	 YoqJZycA8Eu1pK3Mi0pMBCEN3WsksYGxrtDVdrGzerWtcMYZlUH6rbj1wlRU/P1ZbKTKM
	 hF9K/ynKlkghBoq2r421r6GRCZWEQoUK0zclPoclja3B/GVsWLMf1X+qUsTlCo8o1JeZm
	 OlWBrWmmBILgF3PFesBdtquyUzCI//PrQd4Vbae15rD2p7lkJNrm3OqmwUNa2CEGX1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZoC7SOfaFhmdML9CieZE+wRweb/gha+LQEntzSPB4M=;
	b=s2hD0p3UTuj8/1ROEQpwhDAqU6gc8UjcS1W1dXzivYLOa/oGLLr4O3ckAUvxjD6K6m4B
	 8nXPVKSGWafyfDrPfMD727QIjXzUKffurSw0/KFxFi9F06e25UG85CECy6BpiY4+XCBsQ
	 IcRTIVq94nrDxkT+ubPC9MUQtGahQeKWZ3PQ09cICGS76T25rg88G4o3adm6YRoi7Hwwv
	 3SO1cfuZECN87/7fy4HbcTgz1T5znGE7z5+eblqnbaWO0gfpUrck70l7UooT4s7qvC6rH
	 YpWD+BMfeppjbWZx1+thq6xJQXaK7Op/EqZ96XgvH1MWVTURZTHGcG/uBWikDY48kgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrXK26d1;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FA1606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 12:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrXK26d1
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so605028a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 04:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389125; x=1796993925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZoC7SOfaFhmdML9CieZE+wRweb/gha+LQEntzSPB4M=;
        b=rrXK26d1Ja8T7idao0iv+ePy1BAcr0osOfHR4kd7B+X30Kd54PPca344jbEC4hOsLL
         kEUZkAlxXQguOFs6lXdvN0yJgmowV+9s3Yu78BTwrTUp0eF/yk/uOpPgo4UCnG1zqIL1
         YmihMsMI40T2JZkTP4sLg3y/3lH6nhC8XWoY5VsDci5iUMPWTP4qeEv3N13PDxql8m0m
         gG7ImXNjBprYNhGdosNV4UxCC/GFQZd3bxePh6I8EMuww7fizoScjYsGt83Ri+cqRsp8
         OF9thuFPxkRHRItFcV2OvbAefqXcqJlpot1dy6AAiqEuE5104Lpa5m1qqmzSahMxPnVj
         1x7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389125; x=1796993925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZoC7SOfaFhmdML9CieZE+wRweb/gha+LQEntzSPB4M=;
        b=k5+Bz4MkYbFrhjJq7cuOx8MkT4wXt3SdM9fpcg6mwl2imM5YqiHcN4CfddhJuKFAnM
         A5V89B9kTOJE2FyfmtXRxR+Mj7KAFMv3vTHJ8t1iexLAmh46UV0gqA7SLu3FQaj7L/ZF
         gFZGt0JJ/DnaehGorRB/GVUnCbOkxLBqCtA2fpmZAPOUjIDJXcPVIOONYaXxoQwZ8pWC
         GMknUVc2sAiWynWW0+pE8HGXmI8iHw61v8JeuY/zFxkeNpT9ACAlPkLXoYT/9PyudoPu
         GV7LUGyofUxuuvthOU92o+KE6hNf/bmDFJuZSamr1vdhRmcH/prJP9Slli7JldPdiStd
         nPCg==
X-Forwarded-Encrypted: i=1; AL+hErFlXV0+xiBzdyB0qrbPrBb/AqTGP6QgW0GHOEFJtIVJm18H2LdtzZmLGdnqysIRnr6/PF3BAgqui3dS1QnH@vger.kernel.org
X-Gm-Message-State: AB4q+uGWPvgsmwrIG+TdYWhm2lu1XXt7t5z5cabMvo3Pd21OYTHaPhoa
	qh5nEbWA3qudlfHcxhat+VW4ZZBtUfNZ+fKAW3V76LvQPBtwigZnirUH
X-Gm-Gg: AZFdTZfbDSDUBhqZ8KqaYUhv1b8Uqe+cc19YxCP+k6xk4nSoI2NKKnjF+lTdMjOQucx
	+iCvrTOk9QO5VMR3a05/eQ3533KM2l1eze9CSv/xpDZsmzS1zm56ymeansW17fkyk0hmWvOkzjL
	BU1xvMbSBtHHhEFOY69vplX/Ah8oqc7AEs/phaTrpsojY6jhU6icMXzK3uwOSc6RbZ8ccQ8Rph8
	KUfFA4fcrWzqhIBVLTuyVEjBMUXIeTTToTXEW7MMAoLHv6Yxc3cOTBLcYFCfw8Z5rn1KwlUERar
	diQWZTkBMRqH/KtGdQSzObqIhjpfd3ozkSCnDSIuqWs59was78IYBbzHuhSKh0sdDUIWVUHB8Ol
	GmINBGR5yxSoTaBk9aaXveRO8KRentDmFSv4ak7vZROQtyvL4LgJ/xiI00juFh4iff77Du4NhDh
	cayJ5Nqf5On2Am0/Y+sps9+tqeZWgan1QEuMIM3O0jGNNMKWCOuCu8OHM3IzCO4ztWjBixNPV15
	tPQIXA11NmBHpbsULQ3MY9Sf3cZ634ud9rCAxKrpQwDV6tTKRZ8oxjD/T1BKEvJgWmvib8jqKZj
	8Gl5XwIRnIVabHITij7BdH/Xko2fpnpEPwqUNi6fuIh9hKPvNzWizB9fOoU+9cFCOqWXllYHJAQ
	+ctAhGMaEhyA+KO0UqHusr+Q=
X-Received: by 2002:a17:90b:2652:b0:3ac:8446:c1b5 with SMTP id 98e67ed59e1d1-3b5e067d7bfmr1810252a91.31.1796389124837;
        Fri, 04 Dec 2026 04:58:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:58:44 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 0/4] ASoC: codecs: handle component match allocation failures
Date: Fri,  4 Dec 2026 20:58:33 +0800
Message-ID: <20261204125837.81419-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi,

I found the same low-memory error handling bug in four Qualcomm codec
drivers. component_match_add_release() reports allocation failures by
storing an ERR_PTR in the caller supplied match pointer, but these
drivers did not check that state before passing the pointer to
component_master_add_with_match().

The failed add also does not take ownership of the current OF node
reference, so each patch drops the rx or tx node reference that was not
transferred to a match entry before returning the allocation error.

The wcd938x driver also selects its optional us/euro mux before adding
the SoundWire component matches, so that patch releases the selected mux
state on the new probe-failure exits.

I kept the fixes per driver so each patch has a small, local ownership
change. The wcd938x patch additionally shares the existing mux deselect
path for probe failure and remove cleanup.

I checked the series with scripts/checkpatch.pl --strict.

Changes in v2:
- Release the optional wcd938x us/euro mux on probe failure after it has
  been selected.
- Reuse a shared wcd938x mux deselect helper and clear mux_setup_done
  after deselect.

AI assistance disclosure: I found the bugs. Codex modified the code.
I reviewed the changes.

Zhiqi Zhang (4):
  ASoC: codecs: pm4125: check component match allocation
  ASoC: codecs: wcd937x: check component match allocation
  ASoC: codecs: wcd938x: check component match allocation
  ASoC: codecs: wcd939x: check component match allocation

 sound/soc/codecs/pm4125.c  | 13 +++++++++++++
 sound/soc/codecs/wcd937x.c | 13 +++++++++++++
 sound/soc/codecs/wcd938x.c | 35 +++++++++++++++++++++++++++++------
 sound/soc/codecs/wcd939x.c | 13 +++++++++++++
 4 files changed, 68 insertions(+), 6 deletions(-)

-- 
2.54.0 (Apple Git-157)

