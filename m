Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425186;
	b=Zq5FWiS2qjMXlD4vPWve3fziA5hgzB95Lg/SSOMjK1MuFYlHi+wH43VCEhYVWWPq46uV
	 +5gYg/KbL/+X/LpMZw7fBRTQKVFCsKy73/71IH5p2hcpOqJ9WzA5xs7wLGHl/+9x8UQm2
	 Qs0Jg0GsuYElCaMRUSTqoZ4E6TmuULmumEAjSPoXtkpduc0kAvvBOE3rNcqc6/wctEN/L
	 ei+evLUKY72aGWXF+6o1oKcrkocSNvfWkX9FKhZT5EciIbXHUtUdyMZiXf52SJKwIwtgk
	 H6yxHqpVGXk8nUXsscBHvUAgMTZYZYzGNQ2/kcTZzaHCu7pp8p4kPP5RLocICHFylYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
	b=IkZX9Q/+In5ecLUzCb4PY2x9dKJ+eQPBauBIO9Fq1KPhJGfy0ZJH+wxwyXo7A2+O5ARG
	 iWojQLnAw14E/KeRcXSF1avBRtEF/NVLc6nYXZbxk9SYhXXAiUwFbS3eKjBeRoaulY1uP
	 3hwqyKvIjVTUpo464zblJhpaxetE81ecZEdnQEMvMx6fKLEtpZ+hh3ZXSRVpZ+w1enUzk
	 S7bIEkR8j1j24Hwh4gdT5jXm7cutGMMVk57K3Iay+rCe2aDJIM9rBH0mn6on0Ds/2zObt
	 Vk4gg0F6ftdFUc+mdawz6ycP/EC3u2TYxsAYpx/PD4w+G8W5ZcqYB0WLDTYc03aDOOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C6E606A682
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 22:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C6E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c335ff461aso709665e87.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 14:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425184; x=1797029984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=Kw9klONeT8C3Plw9kmaHGPrto1Nd9XfC8FCeY4nSksO+1nOLt2b8peTTopeFcoSOJ1
         4luVyyvZqtml5Ex3KoskUmSkc1eZ6TQg3tAwOCDTm9snm33xavYrh+vMs9m7KAyafVQC
         GIMyrV+URMJCZN3SKtZ9t8yUmlWzA3DMWhmwI9MAHuKDZi/rWNTKja+AR9KsYwDpW/e9
         o8T42lxWefPoWGylb6bIkensnltNL7xJk+RENBSplf6fUiyQGEN5hcBUtXjvqfdoqf17
         wW7Bh2I2NCaa1vm2YHsx2YoscbsyvnfXU+zvSgaC4oxuVZ/OifsKMXRX3nysFtD4HZaH
         0q6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425184; x=1797029984;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=HWVLzyaaja7hmJSeHgtRDLIzOWoyhWb+fI5IVkYwI35fZx+MnMKtJId7KRuXpiVzBs
         yK6tXazeWqRu/XvSgc5pH+bptIfYAsA8KuYoPKSjRuUGJX5CsL2Iq307MtWa0mD5FEsM
         YBfOzaHmBYr1QcnOlBOpSoLXx/q7XyRWuzHgn5FI7dK0JcHKl/JmvnhEoohmXGYeX00d
         UbhgzDtYJ/kHbXaAWyJEia6/veqpGM03nLJKWNhVIqM2tJE8JDJhjHXPKXmDS73kYjd2
         nB/83RxhfxaUIkoLmXRPLskgJtayI+8mmDZmO+GH0HEjme8EnvDLicIj6XtYzB0g8zQV
         rjAg==
X-Forwarded-Encrypted: i=1; AL+hErGWMxQDeUEPKc1LqMZmWYR7nI3KdLWUbV1RYW09RtRqI+kcGONXKV3lw8h2zxgSl+bmInwILbWiI8u0BeoV@vger.kernel.org
X-Gm-Message-State: AB4q+uH8JX+nGnso8+ZCISkHZlj8ZZuwAmGokvOSlDty1zIeeec7aqL6
	9IrozkdQYpsph8+yrpaO84NMD1P1Sx6/qxEA2kGYpRMkdpEtPYA6MvzE
X-Gm-Gg: AZFdTZfjjkMRf6xj9ETsOEzxUdqggBvEtGMM/4+4dXgOh9ya16s4MkYPAMtBKoo5CGp
	APpyVoPuVkvFvqmlC9MSb1uKiCjQBHQT4XLyhudlUoaGB/dJMvqbWOn1GLv6rpg0iIbKPJfbs0q
	sCJSqkusA/NbGNyGOJBbdkIxPPaKWgkFUWZarQNoG63XtBDRGaSM+pN6nfUZ/iMpSdDueqNITuF
	hovlfmkKwTuX3VF4BD/5TCXVq3tr+RnCqPSMtXWj/BBnVSjC3MU3U+ZCqLOtaTVUHY/qhac/IUc
	RRAQvVovIyBuR3ppLXaFQw2fTzoMy55AGPFvMW/NoPLcvHtQk7qP6ZIp45kx/iBC+aXgbzQ/i05
	GmYVZlYCua49wGBH6O12LqAi4c/G/WsLLasu8ERPJJU56d3z5+kArej3jrgqxAPb3BzBPjRktbL
	AEy2LQvYYrdoV7osDNhOPP7OKMB0KD9B9O0c6YKc5s0ozMsqTlTQ9uhBRuwU5pAYP2kvYfG2vtR
	5pkSK12D/QgSxU5QRW6NsXLxOzZIPQLAzNO9fX9uLdGJsNCYGEn1DnIOJx68OeREYYRhtMv6o6N
	DrnHxzrmRyOowbNOS0mbCpiFSE440iUdPwBwNb//mN2X9fViydxTo8wLJ1Sq/yuCY7Kd0yzIqgY
	oMxYjS21+Jn2rOIoo13o6uFcz62yvbEqRzf+Q62AmfXjcXXXdvsTBhixccd7V3X1U+rMDNfMZWf
	CrqjtWKI8HsE4uu46c10ZUD4K9fZEwLV4=
X-Received: by 2002:a05:6512:3402:b0:5c1:ace3:1297 with SMTP id 2adb3069b0e04-5c386186ff9mr943594e87.30.1796425184010;
        Fri, 04 Dec 2026 14:59:44 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:43 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm660: Add the charger state change interrupt
Date: Sat,  5 Dec 2026 00:59:26 +0200
Message-ID: <20261204225926.630082-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, Oct 03, 2026 at 04:45:23PM -0300, Fabricio Akio wrote:
> Describe the charger's chg-state-change interrupt, as the vendor device
> tree does.

Tested together with 2/4 on a Xiaomi Mi 9 SE (SDM712, PM660): the
interrupt is requested and fires on charging state changes.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
