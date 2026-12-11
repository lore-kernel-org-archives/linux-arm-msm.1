Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017334;
	b=f9NmZKt0oBSIImDE2O6nHKzjJ4uMbPNy/ksJHepLO95Cbp8xLSAUS28NOJyQWXdpyMQA
	 foafSCwhIa/ynD8Z8uNkalqMPpWN0CNYyFbxWQzFeJ3ek5EQ6cGwCPKc9HnreNjSgrBIy
	 5Efuf5PQsi6gVXCKbuuZmbfiSepjh8ba3TTVXtF+tv7V6ftb/opMfUzID/HS0EmzNzc51
	 Pw1U/KQDW3UJWOB6KglhQBLU6KmzxARxtkG5e0l2jWHnGQDCerfhQabb4PAAyV5X5UsvE
	 1gkvDXvNMUDNNgcIKsncXEmOFe98EtuIE9/gc9wY7sHTRybUgBWAkeQkrHzejfXwZhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
	b=UVYEAQBNzxCYMMvkHaN1oZTVB/l9qVb6K92ma5Fg65AWCVMkYTOwexvRQJx4tmVaVxhv
	 eU5X3+Yj+5ZjcQWVLlvP5RQu/PM9J1bhfw25z6z+D6bwcBWDyLwwl5AwNEDceTr89WJDZ
	 4PLYKL2bctDVWSgyDw8agMheRs9Emn8Wkf8+2wpABnGZGVep2bBSoB8yghAbkmJAyofsu
	 TxW6AR4/UH6uegZbv3mdOUhB++R27ze6XZHJsd+uJsPIhwh6A82nQucdlA8VunQPmcckN
	 dDX5cOTU/L37z3fkUMWnUdpwQbGD4eh0j+97CMchibRoA/D+Z2Ko234VXIoTJaI0CMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRwnRh78;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29364606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29364606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRwnRh78
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so12287861fa.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017332; x=1797622132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
        b=SRwnRh78QKp1Tm5AzOdMK5Obfvwel3DJC5C6ChDNawhEmhbzN+RgwiafuquUfqP1pO
         e0p/U+IsxUi+F1g4t9FdqShHaf7CfhO24NPz5x9nvFe37YeXH61sycLNjRfHzrqnmtmR
         L5NV8j2KjiQbkEQWseGh+AV053Ho0Empkvmvu6Io8HjR4p7l6jVeiXxVB8RdjxDEa+r9
         nv5KOoXgrZbHspGeANFjDMG2vhASymnGq1hmFuZKtY1ni7ZZD5znWLsnzg43Amy2aDpK
         nD+YxCdZc/DVzS9pKM9RKA7j0qghYrZen1SozR3NdFMhVimXfFK+EQWmRxxorQU3rANU
         S7Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017332; x=1797622132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
        b=dF5eLdkC0heKBp9I4S3vjdc8Z6DweT37FlOcojbF5kdp7pBn799v0Whf4sKOTvp0iM
         sSk07HGqn2oqP45yVySEdeJZiEHF9WYpDl8mE625/cBYV5lrH52Q6fy4EalxUz9acNu2
         RBKxmIqWgIv7PaZazrMVdVMSaq8rzC/dks/45pOB1EKdokdOqf7PjZi6HC85n3uHl8OT
         x9ycI5Ay1aBrbJXrGkGMzm3IOuPgvMR4Tj1dWu38QrqW6lt1ZN5hLne2Sujw7RWaOVMa
         zTESstaoeFT3+nwWK5Ma/JWzYJkRAJLGeXSTh5bHlDEOV9VEA1+ekxhqXqydBu9eosKp
         R6rQ==
X-Forwarded-Encrypted: i=1; AL+hErEVaKdkqDjdFWO2c7WlMzyUQOz2/zMxNnLZDo930tykvUNZWfhIf4YGW0dMtJK/pqlclgrXRShkSBOW6b+s@vger.kernel.org
X-Gm-Message-State: AB4q+uFMdVWybkVIPVFTj96828hYR7b0NO+sSeyTJ1x+do7cawKZx2ci
	Tlj9gXXJtZVnOsMl9Y8dLa7i2QvSPkfsCjKomhIkL6pY9hpg5nRgOjV+
X-Gm-Gg: AZFdTZcA+FUr7RqemF5kX0V8h7nqtfC5tk4OvegcWBXEmHOJjmRCelSarMUowhl7L08
	e05oiGN38VFpLP5EZ3GriDgmNrEbr3McboB4memBl59TNjc7N7pRfyqLuzgFQ5TyHtdOuTSwTqv
	yP+u+Q6YDILzHPIb99ZMhQN9T9f1S82QqGJaqVaind4Imops4PQXyJcA4/mKGWpzJ2n23QPw7+p
	Hu2De6g61F6sy9AixqhFb12qtBxF8baM/AYhIE5ZHhNF9uXDdOXtUzBiWdrqML+V23oB9/zYvz9
	0Mc8A7lRfKUMMxzhF5riYl3uSviV1nWbFm/7H8QzCv61W370aNjanYxSP8JghxyZO9PdCE6OSPH
	tcnqZsM1Fq1WlOwASSWaUMPG7NNfYy2SdFQegQReqN4xjM5puV7a70D7PiXltClEAyZBj7kXINg
	yVzcjdbFanNVawQyWAsE28mrMVtCn7KiN7HLpGxNhqBpboZElOiat/JYUkuw1gmB6y87idk2HXz
	H+Sp8aQTVbh0IVLpqBQGwu0blLlADu44A4Df76dk0QRPDzl5pioNZcqh+/OuuWGjk4AAB2WvqMQ
	P1Cdf2n4XEVCUszTE2lu9Rcmdpo6VODsiOV1JWFoJ5QoGVkuHi8QKsQoPJGdrQbQunHn15l4Y41
	bmlsUmhJD3Yql0Xx2PoCJne3a01PsHdBse/+M3+AE9+drs0IPaxtE6p3swKaZvgiuqys3pngXMX
	LQcw+tggJbNO7ZTZfAtFfeyXVxWXoDeoU2AvfuhCnOOvWlK5O8HIRc
X-Received: by 2002:a2e:a54b:0:b0:3ae:6450:ba8a with SMTP id 38308e7fff4ca-3b2ad3c5894mr7703981fa.10.1797017332023;
        Fri, 11 Dec 2026 11:28:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b292ef0cb0sm6921521fa.33.2026.12.11.11.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:51 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Fri, 11 Dec 2026 21:28:40 +0200
Message-ID: <20261211192840.1105221-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
References: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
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

On Mon, Nov 30, 2026 at 12:52:27PM +0800, Shawn Guo wrote:
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user.

Tested on an SDM712 phone (Xiaomi Mi 9 SE), in place of the local fix
from my report in Loic's thread [1]: 7.3.7 with the v7.4 fixes, the
compute-cb rework and "misc: fastrpc: Keep compute-cb devices across
channel removal" backported, plus this patch, which applies with
offsets only.

Stopping the ADSP twice while a FastCV client waits in an invoke with
exported dma-bufs no longer oopses in fastrpc_release(), as the same
tree did without this patch. The ADSP and its fastrpc daemons come
back, and FastCV zero-copy afterwards gives the same output as the
copy path. Four CDSP user-PD runs leave MemAvailable flat (-5, 0, -6
and -5 MB), so the per-PD leak doesn't come back.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7

[1] https://lore.kernel.org/all/20261209215855.4142856-1-gabin278@gmail.com/

Thanks,
Andrey
