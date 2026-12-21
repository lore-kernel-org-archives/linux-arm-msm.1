Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870341;
	b=KmYr2wQvHNH6nR72QksIlpiebbevi02SpR+R3bNWPAEGImnpXI6HKuNsArkJf/ZMcpc2
	 /4tIL3j0QTchA2oqQbA7eh0HqnJobEtU6EwK230lgimrpwQuXVVMuLQw/o6xEEobHTgZ5
	 vqZq9vbOM8Cd14vLgfsDDhEj+iPOO+QP0FV5c9Xf4Ak721zGxaHCqk1Qlxj0CbwwT2LtX
	 3gip1+Ff2wJgNQoJDFoKKGCEWD679TyNwOne7t+T5etsihGuvLO0cZ6+bqNc/6Ty2IvRj
	 IJ9jFJdLlmxq6x8lePahDT1JA7z+R9qPWOC/D+x4vXiBZQOin7YhwiIKVIyePH7mfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
	b=477078z3bqeK2Iqxh5bmR3QeDxvIH1BkCmnX2/Eqixt5NKerE9gTwcOnyuy+0f2pPakD
	 /70mDmyDZz6rTPeNHdouPgbMdK5qOcqlCJVIr58RTPrzyhykBX54fNN8M+790I20B2hpE
	 aS3iLsLXC13uxjNGr807S0c6oFH07HjV1o+rLfr606qFCeLwkVVgyJnnnPMZdPePiIMJB
	 PMxK5NWlNR04e+ZPBY/E/UXXpLVJy0jeZETHnRVHbr1wDI39cUrmGcjGRCYti1Po0zTUk
	 3PcUSMCGtOxqaf6W+xSHm9bQA003LQIO0U7KfWBkKGlHYVLASKySvm2mWbHjqejNsEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q2Oh+S/E";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6A9606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2Oh+S/E
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56081eabd66so11229211cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870340; x=1798475140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=Q2Oh+S/EESKmqxZC+PWLb6ZDI9HejRqXv9dp96SNijrDrdwCzHMvfkSh1gMTa17Bwr
         Oy1lr0iHea1M3H6KLT8nUOHkY3KxNhQIFIl2knC3qfhmyN5m3lqgrIGJhUXQ+M3VWRVr
         BaMEx2jYT9y12tojFA2nHEqmRddElp0+t/WXAGclRzPVmc90bQhBkAu0h64suwiLIOO1
         /1vows5WOg5qiCu5okTgSIZTvXYBcS/uMTS8JArfWxMNa6y/6CUf7meXCS15I+FKwopI
         UEgARF43IPZyhgX6ZdVvQ0UFXTgssqlFzsY4HGwG1eQ9ov++ya6zlslaacKpt2uJHkf6
         vYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870340; x=1798475140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=mwqRyKG71cWlrf+xcwIeMRO+hhTAB6VnBAchL2JFKclmAlT1SSMWnnctgiuNzmxYFH
         oZX0va9b0S4EqCqZg6Xa31oJGz9WveiKdr7sbOydLhoZAfzkcc5AWir8iRCpNIdrmqFV
         yyUubsSqE22LZIxKH5O+KXgxkuJJV8Q2scPed1Q2i4/cKdC72+QL8TTvxBHDb2Gebmoh
         JSIIVg3el3qu0njyVv37Ohxia9BY2BvazT5Zqm10XWd3zcm20bzKYWRdHBE9DQLwQpCP
         7rXrtnm2GiDjZbcMU7miTHHxj/SV4/YPzIedhjIUyOXCZ1ozyr3NjhcFaSU+IQgr2naF
         5kBw==
X-Gm-Message-State: AB4q+uFbKMmpywfNxdjhaO9zB5fcOfEMShpHf0tZxMelhrQ5y8NIHN1q
	k9uamfE1QKY4KUV6hvMW9xVerrnGpuaf1vdVgPVwe4y6GK7Tt01IgD2SzEExOQ==
X-Gm-Gg: AZFdTZfrwgYHP20mb+ukOuFhFVEZV1g3mVuXJ5ZsRyA60pxQko/SyFH9WgxeLYjeKFf
	4vLcP3yKSyPdA0tIVpsvwqmHLEDEJZU90+dqnTHIU+EOApcBXhjKDpnP4N7DwpgNUTrHxG+eg2S
	T4l7BzV0iV4141o5yell2oitxldmUJujjAUq60mcBZHdNi98GUOcC6z0rPFZ5WxS5eqzlTh7MbS
	yeS4Qd9+8gVq28zMvDUelOGTw71pYEZQmltcVzi9Qg/uGQiaya2hZv5MQWYI+sqvSgUHccj9Tj0
	64FhTv01TZvd18WCtgEvw1tjQNcmYeMd3/VOe4o0q0C2BAefa126FTNEeMOWSSy6tYs4V2SAOhK
	+uskZ2z3ni/llp1mXx1JmKuUadSoO3cB82zOJRjNVYGLnm8DJMuNA+ZxZrIGh0CkJnhs+PqQizH
	FQBSwa8AbTyMTda/wXRUHeyzQAt8DpJibNcQq9iIudY+jrnbomwLcBYgADr5EuL5vQG68GxcIUv
	wdMRcCWT36ATtjS3RCCPqfzowrPu9HJ8mDFAJ+5gPGqMoIL2fBbYblfWH5iSGGM4eDhmKw7AhVZ
	CoQUJBrhNo5J3rRCg/0N26eAlNSkX59SvJU9X8dMEkpU5syO+wE6w9ONNHsEQVPGZsAecqrwD2K
	1fJNIqC70QGS9HlV3cLWpUP8fpF4L7A==
X-Received: by 2002:a05:622a:30b:b0:560:2144:8d6c with SMTP id d75a77b69052e-5606c38e36emr122638321cf.9.1797870340443;
        Mon, 21 Dec 2026 08:25:40 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm15570566d6.26.2026.12.21.08.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:25:40 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH 0/5] slimbus: qcom-ngd-ctrl: Fix teardown and SSR/PDR races
Date: Mon, 21 Dec 2026 16:25:35 +0000
Message-ID: <20261221162536.12969-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

Please do not apply this series. I submitted it without sufficient testing.

Sorry for the noise.
