Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026701;
	b=EHdsjh4C6LPBW7NdFoGWiaU7/ojcoxd5+PBoPxkblRpNj+ugi1qFwgzKd1bZsSCY/CLF
	 LGB1LOij4HFV5CPx8Oxin5idWxxYXmKZJhAknzd3j4hHq3QK5kUyPOYffzTXEyV6gh7Sr
	 tNFm2YvDKNG9od9aZW6LnI04knsiHf2Wxa5Ahcks4a6jxwwXGsjQWodFvYMP42xNXdm06
	 pKrITo82I1HnPPKA902WdY+016EuOc6gYiAD6aFA64wP2YLPgQamfsFFGjSv1wrgOQaDi
	 jcc3RL5XkWzd7o/o6IpcT9ZllZYwjcJHSMlhgLw0lxUCN1rW9MdaLKq8grVuXQMyCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bhatF55YDQXxR/MQGwnRma191xBnhAABDwAomSvp3AY=;
	b=4KSrVp92d7cK9EyUwkZN/DwctFAfzdawNgaI01jcv3s0GfI6BCrz62+Ni3nmYUzGDENK
	 IgY3+ST0gVKtUP9y1ryGQzSt+yRTIjfl/8/1j9Z5M9f/mYTrzJvx3xkI+Mv9jotLM/+Wk
	 33vASKEgOmYrnwHkxKqJLKFayZiIvrv+DAXM93X9RQxACyyGE7ZLLODMTBNzvSGG+YJtC
	 IkjEOEMfhRcBqlHq/QJ66ITXn+gNKzRaYOFBIDu1pA8uz33nfe14hC79/xe/ucQqxVmv8
	 5XpdQiFqNlfxzUi4FlDY/aS18Zf5vyDIzc5W8Zz76RYAZisuY3YJ8dhM4HPs7ptH6Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEWREdEm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7396D606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7396D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEWREdEm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1083918f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026700; x=1798631500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bhatF55YDQXxR/MQGwnRma191xBnhAABDwAomSvp3AY=;
        b=eEWREdEmxU3lF2StOefeI5jjKVMrz6E4W4X61FGvcVK8duFegsoyv0M8M7zMrV23Dt
         PsfCwlE7LjAHCkYhHL4c8wURbZEd2qBIg7ktDUmkvaiAm40n2qQjXLeZkVXXPN+2XtA4
         C9Rniy2wewSzCbTv3jByT4NMXhTK4d5hHkS+d2K0aObFkqGc/4GQaZo/JQPC6PlxA2vK
         7WeQuSYxdxBxGg+4Eh9HSKHAUkY21IlZHBi/aoq4MKIWIQk2qVCBSflUmIQ4y6Ow1Th8
         SXKhNH3/F0st3VaLCo/yc0+Rs7JoL4VNqHhQ2kmSkc/DF7mxiFNc6SjDZtOjOy3I2Aus
         6DoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026700; x=1798631500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bhatF55YDQXxR/MQGwnRma191xBnhAABDwAomSvp3AY=;
        b=aCwZofpiA2YZvp5T0sTX5JeRSIoRRL2FgpXMXySZZB3cVQGxQ924kekQox3qZn0AN4
         C42P6WcMIs1o+A3SFDmnOdzuNFL+5lBZAKRb1qzEoivhQ54t1VVQ8OgadCfyGbPQZI5m
         aBPuZQMrz2rY08lRbRNPC3poX0ZQM+xchpS1TUMx+0QewqVyYL6O/GndJpyFQvE4vyBF
         Ef/F8nax8qnf514M4HgbENyKtn893kdhjOmIBmS8jX7njiqtnlUx3tX7h0w0faAsSxyH
         EiYjHfIPpzDmE0CVj1hHdGaFRUI4Om816EDnYwTCfnFSEwh3lLXD7MEptVn8y4ORYaxB
         N5zw==
X-Forwarded-Encrypted: i=1; AL+hErG0BUfdvAmIPDg2l6Ljz0o3FV0QMsjc/2y487Q8VbB1took6FnxEPvOmU6ZaGGJPs37Uv8sFgU/UIJV9iUt@vger.kernel.org
X-Gm-Message-State: AB4q+uF1wniHR+ZIWvqpUOvqV/pApC+19V/6o/CglV4kpJS8E5h2tt9R
	wnPaHWWXrEd7cPzxpfMlIFXd7/PVayp+7M/wW10hWhVa52mT2yHreDyx
X-Gm-Gg: AZFdTZcrXDaHoWea60jjk7sZ0rI0JNdHt4cAm93/TW7dMQHsmUB+BQc8VPq0dG594Gj
	QuMIC9PfuWP/RjHEwbd4dAQ8B+wGHNzyk3eqpapXdGe0sYkCIalsVq/lp9mQvV35FO9AvbZ/PgO
	WDp1Do0XkUgIMVKI9UVY8on1BGy+JhZxWWlkPbabmRfXbzR13JLfqLgR38nL7aWWgMUFhY4hvNP
	mNMXQbRp0ioRxoAm5ul1kQzq3+Tfly9nz+sMb8Q+jfcOAhSBam1kL3IH7TUlN/BTHTUKHOmjWdh
	ISN4zdNCFWmS4sI6AMH+p08fScOWhmGhQQXD22Vqe0w4IZXLCar5rUplWeL19seFAoN5P9Oj6Ql
	8ixe2gY54J+Hh3YbQM0mLKE2y038pi7L28VWhN4nURrZuEVLPTWH1GwDrHnTNhqJ9HIKljAsDCB
	mQvav4VkQkVjU6JJr53stO0kbNgO4T0dJHbBYucSKsv3T8C4vu4/36KaGWrgwb9NXN3Wch+atmy
	XhXEzBepzKE09vh99qTvu4AwqemurcJxBopms6v9IO7dQX6/Rk/qXWyf5Nqmfib+DfwD6J6hKmf
	ZQgPp7Px4VhG9HrzodMXSxo4cxacEk5uPlOiZVIjEecOs16Fm30yNmhMgvjN+X4TTR31+uwiIPq
	9hvhVmu9di13q6Q08jw3Rcke4g5xroNZLNR2hYXNS
X-Received: by 2002:a05:6000:2381:b0:4a2:ee0f:4fa3 with SMTP id ffacd0b85a97d-4effb7a5b37mr10104955f8f.8.1798026699796;
        Wed, 23 Dec 2026 03:51:39 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm32674681f8f.53.2026.12.23.03.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:51:39 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Mingxuan Guo <gmx472@qq.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 0/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Wed, 23 Dec 2026 13:51:29 +0200
Message-ID: <20261223115129.12233-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com>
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

Hi Mingxuan,

> You mentioned that client work queued just before suspend can still
> run during device suspend. Would you consider a separate UCSI change
> to put both the connector work and the delayed partner checks on
> freezable workqueues?

Yes, thanks for the report and the suggestion. I sent two patches for
that [1], on top of v4 of this series [2].

The first one is needed because ucsi_unregister_port() queues the
canceled partner tasks again and waits for them in destroy_workqueue(),
which hangs while the workqueue is frozen.

On SM8750 the work that is queued right before suspend now runs after
resume, and unplugging and plugging in the cable during suspend gave the
right partner state (2x each). I have no FSA4480 and only s2idle here, so
I could not reproduce your I2C warning. Could you try both series on
SM8475?

I also saw your RFC about the partner that is missing after resume. I
did not hit that in these runs. Do you still see it with these patches?

If you would rather send your own version of the UCSI change, that is
fine with me too.

[1] https://lore.kernel.org/all/cover.1798025836.git.tvlad744@gmail.com/
[2] https://lore.kernel.org/all/cover.1798025833.git.tvlad744@gmail.com/

Thanks,
Vladyslav
