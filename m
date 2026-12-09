Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813426;
	b=QTv39LcFZgXNqXvC4JfS1SAD1reo7pjTIXe0muzTEFeGEfLGSHbr63Kr4R3PFgtUJxE1
	 IpFp8ibLKd6l/bGLJYKdWijbdoonSH+lB8UVLgchExOCbtI7XQBIhtZWIfSeD1TFMDR6M
	 1v/PeuC8SiG70pTR9AkHcUnzOQZQGepV6RLB4kT33foLMuxYYhorcUyqetN6XvrUC4Z7S
	 FquA8QP99v5gN9y5nvy70S8hJpkwj5ikbse9t4Y55KvOy5HV7C9+jsI3l/n7oiV2uJaaz
	 +mXqnSArGK9Z5ZoY65z8q4zO6I0w0UTXTc01vRan+EoQOW0xc9YzOGEOuht0u9saeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
	b=bAB9zKFCsVxdwl7XROUvRAeq1fRq7/SbcTmliaWsyJy+DX3YdxCC9yYuY9fYVECIPdE4
	 liiN9WFXnY8hKSqBIyHKFmOZyOtuQL6kCVtjXGKRrVz3SBdj2OF+npUy0rj5R/s7nPhxT
	 7U2mKRSKNtJducsO+3Kh+XVTMaWNidgKvisunl9A8iS6xvtsKj9X8dVdu6hF2Lzw9qSui
	 ZXDHroXZvRV9titSHA9Hpxeo3Yrei+k2AFe48YTNh+ORkLbWILkwc+pGIlrIpk/RJ3yXy
	 +omBoHxoGHya2uQmCsgO2GA9Jfv2/648MZZusWwLuY7ok2nuoTnfHKKfYmJRG5UMriw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLj0Lxd7;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DDB606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DDB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLj0Lxd7
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so941146a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813425; x=1797418225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
        b=dLj0Lxd7veRzn0n+ipFo6Mi4y5gHXJX7TNqGz9BmRZQ6l9IDfwfpGdJahBXHoFx/dx
         Q0h2dwz63riZwz1CtN1/aHiAVt5EM9/VYzLLI6H4Pm62YrYzP4upByskoEEA4lOT7Ha9
         SqpB0sN4R1eXAc6bGIikXsG6HkEdu9HEAAJPG+xGWuOMEuL0c5DVV7RxXMi2OfRFZzLa
         F/5n+OIOUb+sDnPIyJX6cUhrKUKXNei08xG/I+BGTSSo3hd4eMeolay1+3CVNzcoXY1F
         WFyYNFGIFgWgDYBRyMTDFtjoHHJsH8WDmaTkQl7muSRn9GnIOXSeZ5GcEAkHrXJCGwd0
         QjyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813425; x=1797418225;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
        b=ubefiHBJmL7FTGyop52FnKCOf8nvQ7+1wLY48CjAm34XMWCIP6bKvPfxyPOa4/80mi
         bqjrIWXaZquGC+25dVEUgDmW8K89vlO8thjzEMdG14Cqj0+DbL3XQ8pBbX75hMJHeauN
         4cEkUgfHabcIbuAf13KjTvtrIPItJ/xTHYTF1Y/xE8H2Fm3HmfeCRA0/Z++dFt6qe04w
         fJHoX2Kjrh4BC/H/IKhlWEcuvikKiI17Ep51+fU2a7VlTh1BITqokQivnBFxxF8fGte0
         mgisty9UiAgMOg4Wan0SeiUOdF4tY/H1pzvBXpTSFsGavBx9GRlNYOKAIcLIDm+tggMR
         SOKA==
X-Forwarded-Encrypted: i=1; AL+hErFf77D24RBlpnGTWw08tJZVV1I98YG2kvQfFRW9DZXCd/1T21Lp/DyQ3YU/EVmvPRy6dqQTdKZYEOR7mMhz@vger.kernel.org
X-Gm-Message-State: AB4q+uHENuf8zkaWGAAH3oug4JeRe1cgfBSMohVLAc+RdRB7TAJErno8
	Olxv7BWZ7IhUx0SDa2rq/1DuSUddzc/N4HkDds5IGp6wrtSytep0/zxH
X-Gm-Gg: AZFdTZfBRFyPhFRAwAXCtIOL9Apw1v7yhOmLqGdGi0EzH9Rn6rtGYwuWWIub3rW8yre
	WOUkQxXFd5q5fC8vYB1S3pWof9dD92J0iXi1HqStyks7U53DHHyBvbeLDnUKkDJdiVsHpZ+z07P
	/BQ10kPjWxWbxT07Cp2R0MBi81HMQd1WpbclqL7oKMHRkjWVJEjUqB5CjmM6G3lt+q2InVB484k
	YqpJTecSyb1k+LuOiliBfFRgv9W1AX4OzwF3pPJd85hib0QOyfiSpM6IZYIQFO0BA8DNw8wTSIB
	GgTcNhOzl91H11LnZLELvURmYtkgUv9iOo27KFE/e1PuY6w/4ywTrLdlZA6QPQg1FMYziy7sfej
	8ojXMCnc1tA1rv+fyLIxJdmUjhS91j2FjkH4ActZu7JL75MYQIaHGWzKrunwHZnNNsCOolh+Tms
	NgFlNWjZkv2mFP7zUisFIr0dPtKYN/D+UcGoCZpkJvuwYdno5VZrmUYaSZ/bkgLnYRm1xAqAxxE
	Nm5U4qjrEYu8mlrNITPbe8NQkte0BvCAACM48+EYpOgT2cIncRPGO/yH/8kW41YZhemwra97n6C
	LvzhalBQrb8=
X-Received: by 2002:a05:6402:c4da:10b0:6b8:a236:2eaf with SMTP id 4fb4d7f45d1cf-6be5d693dc6mr940694a12.1.1796813424622;
        Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ec2esm626644a12.8.2026.12.09.02.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Message-ID: <6b193270.af959874.153afe.7563@mx.google.com>
Date: Wed, 09 Dec 2026 02:50:24 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Jianping Li <jianping.li@oss.qualcomm.com>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] misc: fastrpc: claim a reusable remote heap before
 assigning it to the DSP
In-Reply-To: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
References: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Konrad pointed out on v1 that Jianping's series already fixes this in
linux-next (c5e78d1c30a5 for sm8250, plus kodiak, glymur, sm8750, talos
and agatti). I missed it. Please drop this patch.

Thanks,
Vladislav
