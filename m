Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307695;
	b=JaxV7BTs5V+Md6g9DOHSIM15vRUQpA7sPe2PkwMEaTtNL6I+9WwxuYrDQWgT+/xnADNk
	 whvU0VSIkLqiRCZEEi8jqKxdwn/zTopvH+PH4x7+DF0dMubeBdYfs3/NqPj1dgMXylkYi
	 totXiNRTwXNL2dzekWuNPlvBwTom8Nj6ry5gVkfKMrz1xuSci32IELp2uGp2B0El1oauS
	 /cdDjiIMiXsWCOpebH20ikxsLQMo5jUcwX4614FBYAWcw7mwgduNwwDNAFufYg8L6v8ru
	 GS5gCWPhp0EZ28oczMtHrhGuHE8iuzF5BLYLcO0jm5eo6ie+E0T+orv4QSokTumFSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eI8DgFk5Px6TSF/mqn0+efAcQOKEaPNjpohy/7mvHmI=;
	b=Gy1PyiU7mIYLvQDqMwdb/C/iQkwUx4ZZtMQoLxqM0P1vBr+w8i5g/R72ys/kAI/ZoF5B
	 T/88lTBH/AHdVWFKVcWq8/x3d+FbtmTDM426TpXaBTWOmKLUL0WoJleTo9TbXN4dKXtHm
	 yfEWnXtuYmVr2/uiZbQHsbgrz6YfH2kHnSJlSJ7fvlCcLxkGGEcv+sA7s5jLujm5hJHC3
	 q84T855W6zE3i55EkXKcnw7KAeqaTIFvoAoTo1LM9bxppe0bUr54QUCeI36/dCQAzhoRe
	 b62nPZJ871JHKF8zqFbCzh0W4n7Y95ra3L6etMcNRAN0b5Nq/43NcrcFLFxC9SPeWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=je61luG3;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33AF606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=je61luG3
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f04824c47bso32574135ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307694; x=1796912494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eI8DgFk5Px6TSF/mqn0+efAcQOKEaPNjpohy/7mvHmI=;
        b=je61luG3QkT6TOIE5p9uTNKVfAwyPAEkhchlKZ7u2vx6aYIT48+LjFjrAmlLrQog4E
         /GmsVEcj5TKiII8kc1pwzk6fQd4RIXHYLdlWGGM17Dc3xJNFHltf3vB9kKJDW9rouJVl
         utrVz7VSPQcLt8gkzkVb9N/a4vVnCw1DMUMnPm/TagPSTciVoCFkBPwWTsNaUufCHsZy
         +30+2H9H9EpIXWvKV1VHvhDbZ6yAuqL0qHTKCBMsVmzanreFrq9ivDGQtReOKM7wwLna
         iCRbfLsJqmd51iybRtmBA96mjF1IP76GGBcy00whiXqtHfos96aiTyJtozNFfUcz8lMR
         FI/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307694; x=1796912494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eI8DgFk5Px6TSF/mqn0+efAcQOKEaPNjpohy/7mvHmI=;
        b=ZfFbVIVoiRzRImGC2FcP+i7pdzjSoagsdH73MPfpYWpg1UKX29rm0G6m0w8hAo08R4
         bpEA0vCW0vomecB3/08a1jQdrvS1WL2nUjXzeyzb5by3F7CnZMB9BQRxPUuKgrO7X214
         9VOtBcWsqZWGTKHlSoEOEPLmX1+WUY1JTM3SVuNMpM4oOnD4sBvCretu1CCbV5eadpWB
         K8FfQn7P6QXrNGOZqcJ/CRlBH2bTx0+yK9k65DhK8T6228c/Q3/4BBm7AbOlOzZ23Mvt
         ifU+ZEf497XmGprKm1JZjKdVj00f0mBXHJT34VG8fP519lOyAKzK1tf9Fdpy8Hd0/LdE
         H6hw==
X-Forwarded-Encrypted: i=1; AL+hErFwwJeQbFBhGEpGbGRE3oPeddAQRRDvKcCQ0bPMjFyOPmvJbac5/5JzG4/t86IP8qYnzl8sE/S0wax6eFc7@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bd7pKcJmhWRBmTFKPibPE/gEtkK6VBKovai3PDYLkGaLFxEFx
	YsPKQUu1XbX1KXuVsxU1N3fQl6s0KnSZId8DEzgR8IjR8OrOw6nNrl0r9aQVYiISug==
X-Gm-Gg: AZFdTZfCLCDqdJ+Ivlhw8AzKiRmyq3ry3dfX2db0LFLOjgg1HKwFrjDCJwEz3m/U1/b
	kM+FdI8D18ogOB+ib42UjlEIuAaR4snC7QgMECqyo/CECsCf3txC0wZC2B994KqKao8GlnAzePo
	vdk6ULO6gteKn27J7u4E1n06osryto/02N7f8QlfGN96E/H4YLAHJ21izbLyUQucTIeXjxtlAKQ
	uU3SKdZBT4p+ERhnH9CROuy+TgxTGAcAWNH4b9gB/tVA3yP4+0eBszxjTU+Ltqzfdc0iLxFvTXF
	1IPffiUnnFjw4x2UuGN9aojoU/sXjjDgXa++2A451FDNP7uWA9lnxp/q/jgRZvTIvYo4AcbIcxX
	bSh5FlhCtJD7YIzcmpMVMSmYcYmrKQz5KW4J+l3MvAX0l8JK1c9GuO9Bx46zrfWk6oFQp38yVJ0
	Ba03FYmJPxFRtpD77frkuNnABUOTkhufgJND9NNUFwMXOubW44wn85+EiWHuOQD9jbPuQlYH8wh
	pMDuvEhp7D1kT3dnKPYbteluJYvf2zVO00gXpK++mDP+B77XGkV45skROS75f24ZXvgVnU1PhG5
	k3eccePcVU7vtlWtlJad
X-Received: by 2002:a17:903:b4b:b0:2e2:d09f:d770 with SMTP id d9443c01a7336-2f03f18fcdbmr475343925ad.26.1796307694066;
        Thu, 03 Dec 2026 06:21:34 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::243:a1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dbe86sm221141595ad.32.2026.12.03.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:21:33 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3] selftests: net: add tests for the QRTR socket family
Date: Thu,  3 Dec 2026 19:50:01 +0530
Message-ID: <20261203142024.15053-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630210271.3146.11727363632224442979@kernel.org>
References: <20261202120303.257866-1-muralikrishna2444b@gmail.com> <179630210271.3146.11727363632224442979@kernel.org>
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

On Thu, Dec 03, 2026 at 12:48:22PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] qrtr_endpoint.c gives the fake /dev/qrtr-tun endpoint the
>   fixed node id TEST_SRC_NODE = 5.

Agreed. qrtr_node_assign() gives the tun endpoint the id even when
another node already has it, so a small fixed id can be taken for a
real remote processor on a Qualcomm board. v4 still has this; v5 will
use 0xfff0, near the top of the 16-bit v2 node field.

> - [Medium] qrtr.sh passes on only the binaries' failure status, so it
>   exits 0 (PASS) whenever nothing actually runs

Fixed in v4: if no test passes and none fails, qrtr.sh now exits
with the kselftest skip code.

> - [Medium] The commit message says the suite covers the CAP_NET_ADMIN
>   boundary, but bind_privileged_port in qrtr_sock.c does not test it

Fixed in v4: the test drops CAP_NET_ADMIN itself, so a single run as
root checks both sides: with it, binding a low port succeeds; without
it, binding the port just below the ephemeral range fails with EACCES.
v5 also checks that the first port of the range is not refused
without it, and only trusts capget() in the initial user namespace,
since capable() checks that one.

> - [Medium] The qrtr_endpoint.c header comment (lines 11-12) and the
>   commit message say each frame is malformed in exactly one way

Fixed in v4: zero_size and unaligned_length now fail only the check
they are named for, and the comments say which checks cannot be
tested on their own. In v5, size_exceeds_frame uses a frame that only
the size check rejects when size_t is 32-bit.

> - [Low] Since commit 3b536db8fb32, qrtr_create() in net/qrtr/af_qrtr.c
>   returns -EAFNOSUPPORT for any network namespace other than init_net

Right. v5 mentions init_net in the skip messages and in the comment.
qrtr.sh does not need to detect it: as root outside init_net,
qrtr_endpoint still runs the tests that need no socket, and a run
where no test passes or fails is reported as a skip.

v4: https://lore.kernel.org/r/20261203122145.144381-1-muralikrishna2444b@gmail.com

pw-bot: cr
