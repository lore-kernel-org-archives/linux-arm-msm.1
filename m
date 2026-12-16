Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423306;
	b=PY6zm/Q8GFJXmvuvUVXfoywjqD+81hQDkd0YSHnerhRjHfnpoT3ulO9jN2/ZVBP0YnPz
	 YN8UOBWB+utCxCU0B6tXQ4/0e+aaICbnDq6M8mEOVnMWhuupoOXgr05GsqJ6EvvvcR9A+
	 WOfJ+fDID8zs3aLW+x609xEp50X7P0AEAbkWwgEaGbAUSCrVkSuAWW3PCHaeI5EeFNoXv
	 YRlyD6vZN7pD7MSmlerFs02Fja+Z5v6Vy2J2iMjf7WTLw+60J2XV7MVHtvW5Pbg3Wkeu6
	 LG504O7yfyFc0r+Z8KjyVA027E04rxycnaHb36JnZqr4SC+irRh+t6/scan3X0L+DjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
	b=FWMPE/H707R7ylnKfXxJIKtIis5cPvRVBjY59SBTJrl+uTNhpDvle9GWng8czVkuJUzO
	 Jo7ckfW44uosxrBcbQeuD69S6Nb3s/1CWFN+eIq6OZZVO5YvqYSH1UYIfJLOSs+iAXlOp
	 lc2lqPUFNVfjgqFz8RddGlBaJlEIzQci/14X1C4WGPEVYVLDu8iSIE7DEQ36+BgKXbXnU
	 naul2bH1bJ7g/GGzO/rcNdciILg/AiSnZo0cqHSLB7fxk/Pie4Zqm1ChO2DE4rEo8rva+
	 gKYbwgPWYeA8Uelx4TS3gC3ATMSzoaSmnBpknK1hnvd75DB5wxW6jo6j34WArXLAewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N88uRN+2;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA8C606A331
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA8C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N88uRN+2
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1525052a1so742747a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423305; x=1798028105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=N88uRN+2LXcCM6/j5BAbrhCUS8aShOOeswOv32CKj2y2ZBzY9qtafV7o0M/01ZVESI
         j8xXoOKQlwCe9rfmBXB9TEIVcdsLylvTuvUTPagVx0MYs8ZeZvaH+dQuGFWqPQllJv4M
         96vCt54z5haiGRystYmozs2ew9Vih8LnR05xc747c52UVoaKD6wb/zhHLXFFf/Ku4Ihl
         A5Q10eQ3tWJwjxgBBBKwbapw2wstJCvdcDVJdBv5/kLFSa2KSJVsye7lo4aeQv+W4OOu
         +S8xvYYvQgjCbVPrd/bqiHdbxDSZvjXiFEv2FtchyAEzu400gQqGGRV7dHsN2GcYEfOI
         sXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423305; x=1798028105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=dxZ4QhuznlzDex3QV4nq3H+bte1qzoT92JWPXnUEC+pSIUjpaD55EB7uz03jWc8aLa
         R1qi66JSf3lZvozCQdFkO2Rg/jAcjCwrdI9cCOxYOOfu2qvmOhtt3qScQBe0TK/X6wty
         CSl9W8WyzIeesxVHHx+6qcT5QRrnqGiHWlpf49EMdBzfq14DfdV4/tFpYrBXOdvKUvVK
         9+72DB+Oz/GRttoNgnRv2nIfSkuHLg+6HqobDfL3yiMC+OMjMHXFPXMfwETPZ3ysMZ6w
         p0vt74Z5mZ48oJznie8V3Ly2axAcYyoJ7tPb7zGwwf9I0+9TqmPquRo+dEGM6jODKqwd
         iPhg==
X-Forwarded-Encrypted: i=1; AL+hErEbIMvSIgU5nm8ZWkIAXYnJpWbEgr0kTEEUuChGXm01p1Y/IUo4ojqOv+c7OCYqiqgeCfaARQ1nVDukW1vS@vger.kernel.org
X-Gm-Message-State: AB4q+uHyafZRHj6szduZBgMQO7luXzuS7HXYNld6zmqYEP/pW3uQBWc1
	brS7vyAQE9QDL5UzxLlr0qf+GyLwxyjq00VbGSRcjdORAANvwNZY8Wrx6YgSH0wf
X-Gm-Gg: AZFdTZen6PnQO/VuqAF5vS2prbEGn3uWex857TYg0hwADOyd3E7PwYcI1gOI0ERvwBt
	SmoPhDuU/BJbYHWubrbxTUgnUsOlHrhX4No1I/ftY9RqbK3Qxttwa810G855isqzQA9O+Y3aF7A
	mxBFAfQxC/966grigVPTFhsSWMusIPTTP8zL+U33gsskzo+oUy4vQc7XSieI9HrFZd3FXtnch4t
	7oKdY/eWG8QhFgk4abLvNOcdGnuprYBdlCQlAT7dchmiYKeliTtG+jboGOO6Buv1/Vth8ZVdBF2
	8zb7+4YjYIXm8TfV26Vq6o7eHTxdVxT9Zf2deUakcJSkND6nwOAu8iacfgGKzt94dopDXtfZxq3
	CF6sb99cxBOTJ6aOyZh2BPqjgSGf8J2PnOcEV5lkjcBGwIiJWsm3SQCktTlcx6twOIS+3BsE+qa
	SzU7OoSvmhzNQpy/4Wu73VCd7xHNK85o/tt6JKZGnYEb1Z3B9krugCk/V4+EAOrOeGKHK2vP1OZ
	5MQbN5DTl3+2jPiwvoxSHAG8vtsvnnKSB2/co9mk1x4UUYFPcKGqQqCw18o5eGP5DEnCSwkkzt4
	0pK9pVXJRVXF8PSePy/UrHW5i/P1JRA8TjrjCqtEuwjERYF4mwS6tuUCc/Lcf+DLZ2TUG14L4KK
	e
X-Received: by 2002:a05:6a21:8a89:b0:424:4bd2:e1bc with SMTP id adf61e73a8af0-4282da30523mr2393709637.4.1797423305069;
        Wed, 16 Dec 2026 04:15:05 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm2560285a12.3.2026.12.16.04.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:15:04 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Yin Li <yin.li@oss.qualcomm.com>,
	James Morse <james.morse@arm.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	trilok.soni@oss.qualcomm.com,
	aiqun.yu@oss.qualcomm.com,
	ganapatrao.kulkarni@oss.qualcomm.com,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on DT platforms
Date: Wed, 16 Dec 2026 20:14:54 +0800
Message-Id: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com> <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com> <9edcc425-0884-49bf-8402-0f435af052d0@arm.com> <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com> <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com> <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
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

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben,

On 16/12/2026 11:26, Ben Horgan wrote:
> It would be good if there is one. I expect it's still at the
> experimenting on fpgas stage though. I am not going to impose any
> extra prerequisites for new DT bindings over what is imposed by the
> DT maintainers but I was under the impression that fpga wouldn't
> count as a real user. Please let me know if I've interpreted the
> situation correctly or not.

On the board DTS: providing the complete DTS file and merging it into
the community may be a bit difficult - it needs internal discussion
and will take some time. That is why I initially shared only the key
part of the DDR MSC node, which can be made public directly.

Yes, we are currently at the FPGA stage. We plan to base our
subsequent production kernel on the 2026 LTS kernel, which is also why
I am pushing some of the MPAM features our platform needs towards
master. If some patches are still under discussion when the chip comes
back, for example the device tree series support, we would have to
cherry-pick them from the community first for feature completeness.
But patches that have not entered master cannot have their quality
fully guaranteed, and that is not what we would like to see.

Actually, I initially assumed the DDR MSC would be a very common case:
after all, MPAM was introduced in Armv8.4 (as an optional feature),
and it is drawn in the MPAM specification's diagrams.

Thanks,
Ping
