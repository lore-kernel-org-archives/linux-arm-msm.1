Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076839;
	b=mA0N986BcYjgx5LxnPO1gRuFHLbLLYe5vaLAf0sHRcuxtMTVSg5OZ+0VnQsGSISQeIC/
	 +gKs5BdZvGsvfEfoLKFhOfw4Od1pkUP7U3GUQ/69OcCw+wuNnwG5ddBQdnnE31uVU9UX7
	 kdD6TEsOyfmyolTDkC4FVBfgIw6aRKs8usWdIOxt0px8QsYl/m1YgJytdc37PbCQDUU3z
	 20Hb+rP3MnmDXYHY1X1/SbkyMVdIRgF+LEwkdkKy8ci4iUnd+6bG4wUmCBUOXi/GS0pn7
	 4A5Kmtuu+gPr+zI7tzUv9lGxyVuOxhqW68jHnomnEvLJfGx2d5WiL+/nSrsppfUwc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
	b=r+MncSr7H7uvj1S62CvgNBW1ZzwuCF/6JKCpVAO2fjK+vW9jelDyjX9ED20URnGaI13Z
	 Lo7N3P5pIX+GXuhEfNW1sQQZu+YZ9Y7xpkLch5RUB/3atiG0oKwtfeqS4RvJ2b2+8GI6e
	 D9fksAxT4eDO0H8SNlC3uaviTcTxGtD08xIy4LQnYy/PlM4EFS0dVMXvcU2ZRb12VEHR6
	 AI1IEZuW6jjpPUZ98oA7jLeQD3TV4pT6cvjIYD7qMyY2sL3/2WOhUrCVcsTZnYENGZBme
	 mIlIGWGHDF/REfvy4zYoJGMlyY7IRc/a8zyAv59jb4wSUHwspOp2ZGZ4krPIptlJCSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AE4606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AE4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1358052f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076837; x=1798681637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=kalf2WyGZ/AhC62HUbC0qt2rSkNFqgv81Za6ZxgtxoxAEvff+zog2C7IPk4pMV6b7q
         vo+0RTb6Xv/WYa/r4nG8mgVShi2wFfPjtenqlCmPs27HgEoYRqTYn4QG3VaOHwRtWbot
         /Bp7gPJzWHmcp45cUYKX2KgGg31+SVqquykcVnssjEEqAhDKYraeF86n1soVWcJnxTYm
         6AYVuzty/A0R6szkXLIbHGy507Tw5wufxYueoA+ubrnsPBFYFzhPYeMHq2T5q3if1+/D
         JDV7TTYpgd5QLab6rFG9PRFsB6X3gaxr4ZUoDC4I+agRbgrc1kcaunehd97cl2VX3MNa
         u9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076837; x=1798681637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=Zd4jXIfRKDUUWW7wl0T8kwvNyy2igRmDjhfhw4aThEwN0it8zDTl4IK64pSu/gejIy
         q5BNvemyRfUWQcMPXH9HKviDA1m7TA4VYwy5IbfriQHNChmffJT4IoNUnfaevTlKvSLR
         ybX9wUJEZIv8TWOKZMm1v0KerKBao3n3iXWTI2TRrDdyJWxXjeFjN8PV2U0stXi2xEie
         CPBBDDiaWmwh/42bj0A+jRsZHg+TxVujETKzGEvKfgtE3kY/Q29QqRmmmlkEitnSfKjg
         FGpzxdntaxFwicIdGvdU7GgJz3mFH0agrWJLZE9Qtwi6IFnwI7+G+Vk+muRuV4HX+WO9
         5CQA==
X-Forwarded-Encrypted: i=1; AL+hErFTg8qSuRe3tXx7qkxvDHgtdrOfGda16SuCt6Z+r/JAkmdg7IX8n+NA1jQfaL6OBTFL62tmJDng58Iahd4v@vger.kernel.org
X-Gm-Message-State: AB4q+uHQk3tezWZH6KEG5ZSk3YqO5zXjTrhjzWWl1G1Z93r7cYk2b0++
	nXXe4g3tfgfZg+vHTzJoq/+ZxRm4G/9CpoASA8ImJtepgH+yq5n13Bjr
X-Gm-Gg: AZFdTZeyCgLmrMgkrbKoEBPYrFqxycPH3gRNaVdZHxFgXDIJyTVjxhtln1Xe8G6DAg7
	lvkhw7Ku60C376GE6Wo3FHYa7lOKY783NwR/KAoevjiBFww3N7nFl4RPUFbt/vyCQ7fSPeGpKeR
	UxkqdLAXPtS+nlukrTr5awu6tyX3GVtOlVANzBDny+tXTYAFKvONu2byFSoUd2tIzah0KOOqpp/
	Iih45PQdZlrzG4efdZmWfP7PDEcgkG3STz32J1Vbi7Wo0839boEJyL3N8MBnyRNkQRz42bhT3Bc
	YJZcBGu5CW8MmaXnMObHaTQKGHk+YEQCH7t3ODutXR/GjzKULzvy+G1fT58MgucviF6EXMxpyvS
	p0qbm1ducFnN9d2TyhWdmymcRow9JvnCtM63mTodLbADRixgI3erDU6qmM3iRMq6iLrLeo/TXtY
	LbWP7ouDRkVSXtOV6QeDOqLFwEw1ulC67EDEux18vhepCJ4NW5l07K2aHsaW0XtSiiud2rocPVx
	NlSI/LA/kgxFV8Z1z/cdgcer66AdylzGTEMQ6rZLZt+DW2hYTUxFyvMAcdqCgEpNhCZ8BK3J/Rq
	Acbf8vPY49zri+Swr8HQmG+EbCzwCOlodI0Fc7BBCMvH8PwZh52CD3dclTLIklFjhhMpDpterC4
	x1OcQptP0ovfx+o8Nzn0=
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr12101936f8f.40.1798076836885;
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm2852527f8f.5.2026.12.23.17.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Thu, 24 Dec 2026 03:47:06 +0200
Message-ID: <20261224014707.14265-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261223140047.1414687-1-akuchynski@chromium.org>
References: <20261211161608.1773-2-tvlad744@gmail.com> <20261223140047.1414687-1-akuchynski@chromium.org>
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

Hi Andrei,

Thanks for the review. I sent v4 [1] shortly before your mail, so this
refers to its code.

Canceling con->work in ucsi_unregister_port() is cleaner than doing it
in both callers; I will do that in v5.

I would like to keep the rest of the locking as in v4, for these reasons:

- ucsi_ccg_sync_control() indexes ucsi->connector for SET_NEW_CAM, which
  can run until the ports and altmodes are unregistered. So
  ucsi->connector has to stay valid until the port loop finishes. v4
  still clears it too early in the error path of ucsi_init(), I will fix
  that in v5.

- Because ucsi->connector is still non-NULL during that loop, v4 checks
  ucsi->ntfy under ntfy_lock in ucsi_resume(). Otherwise a concurrent
  ucsi_resume() (for example from cros_ucsi_write_timeout() or
  cros_ucsi_event() on PD_EVENT_INIT) can queue resume_work again after
  ucsi_unregister() cancels it, and ucsi_resume_work() then walks
  ucsi->connector while it is being freed.

- Since ucsi_resume() checks ucsi->ntfy and ucsi_resume_work() walks
  ucsi->connector, ucsi->connector has to be published before ucsi->ntfy
  in ucsi_init(); otherwise a concurrent ucsi_resume() in between could
  dereference NULL.

- With ucsi->ntfy cleared under ntfy_lock, no new connector work can be
  queued, so cancel_work_sync() in ucsi_unregister_port() is enough.
  disable_work_sync() was added in v6.10 and the patch is tagged for
  stable.

- EVENT_PENDING still has to be cleared after canceling con->work,
  otherwise all later connector changes are dropped after re-registration.

Does that look reasonable to you?

[1] https://lore.kernel.org/all/a4d060a57849c9830981217edbd5e6ec203a349e.1798025833.git.tvlad744@gmail.com/

Thanks,
Vladyslav
