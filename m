Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220018;
	b=Hvxxjz+XaxV0SmGEcEaLMUEJ9129w9qxeSrHinYfUnURHb+dC7StWZ/cPM19ohKUqV/C
	 QIZeni2WcgEz9WkKLFvN1lDgG4WrZW1j8FE2Nri6aaqTnhFKDrtq5+H7EoKEaQs8t1z0y
	 GDjHQCe54M814efnfCK1unD38lbhSj6AW5HnFWj2k5Wgwync+R55o8C/7thOl2vyOr3un
	 3pczaNVtUGt8jcuJ3N+6PGzBW+UhnmXgXiKUlyGjvIvceFNHwWi3j2HJULEqTs/aO+c3p
	 UlphUxhKuK2JE1xs4iibOQtznp16lmTuhN+KafXneOhWvEL+aFRP6NkYqT+n0CoN1yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
	b=Zj68Te7m5uljITGbmKT9vvejx5BYR7ORZUL6/zOmKl1go7F4Jv48yvCQa8bvB4lINhk8
	 nvLDRiqLqTeCkgUJ9I7a9TuqTjcpaFWc6A8WBZz8PvGWpdggnucpEz2EqZ2Nnpfo1J6XH
	 pnOc7PL0IHfLYCU8W6Au4mRCrI4D82BdGNbgHtajF0q9SsL56ytInZJTpmAsXFdXo6il+
	 hifLn30iiVTFZirtTq2abjp9Ucd5VOHFE0vx5aspcY6lWEkR3iHVHJjJSTEx1FNWviet4
	 nfB3zOQzAu9YotNsg5VtXf5LEud8dpQ47sDN+QXalT+iFte70T1tJkOiDHYMG9MJ6Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbJOoys8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAE6606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAE6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbJOoys8
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c9138f7edso63364885a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 19:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797220017; cv=none;
        d=google.com; s=arc-20260327;
        b=YmvZWDrX/5REWWcQgvcOypZyW1p5+LxFSyeGOD8Q+GIgkag/bppxZXzdJWd9AK11d7
         vLZBcVVia4q3nN0UnaGoEbqajhJ8AhIyMurnFpwk/pyFKkK+e9dN+cQgJAlur5AqWpZX
         ScOOTcddxC5VoOiZhSAkqCv9txHXNHGnVbYAFA24ynXZpXGxEdUGQvr0wqykmr0MmwI1
         zN6atw+d7cks43PCLhhufY87eN6LX5M+OvojHBE90Ll9+4K8NX87S9ot6YQimcY9WZkB
         7rMTnLyGs8OVf5gVPVgXDTbouXmd4+AsyhsLAMgerqsxYKyDzyaJPubvRWYT/CmS7iBS
         w00Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        fh=LYt8muKvdRKErx7uBFT1xKT6opxxpWMVjj2qn/fHMs0=;
        b=q/UKngI9LyW4O3ZPgw7HClroIGwtUtc5RrqokLRBwyu6hlGdRSl/MUvSHEB17yulB/
         Np82H2+fCeB5FukaY/I3TtI7mr8T0yasiMeWHe2YJifNcW3SK7py8Cn66CmMxAVujOfr
         wS56/JS4shkiKmkaFZ/7S388XoNsVnHZr7dVC0mghlkHSCi4QrbhpQhbqss0zAQ8yAzq
         IPzx15B7LakYBaM5URce9Ip0xATy6x5ka6MP77bubKv8M2pDngdvIs40qgwEwuaXt5DD
         107+hA3QXvRmhuz4zrwyhTjXlMbTcJn9ilKi6HvAXs2V2NVeo3/6682MZ33OksnQJWSm
         elZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220017; x=1797824817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        b=fbJOoys8QMKG+de6d3Bcp/H9wBNlSslW7NR5qiJ2PJPZ8elhbzdSApIlZEyBLILSpJ
         QreSh03Oq5zXGfRaRn8rIgOKZ4t/6qdXjTERRCrmSMvcg8Vk6U/8hteB/9cjV6Kjk6t1
         AiExw76QvJ3qXQDmBFz1nev0xL8QgoCc9gP8p1ShNY5tZ2wpiNS0TjhkSdY6lrr/EfhR
         6mUiV26h736urYNQ7K10w8h7YOIRk83POgptom80aICbcOlKZWtmGeMzlS6mqD7aFrPi
         bZLVqIvcw1EiumF7fXrf4B5Cc0aS7KJmgagU2IQR1q0VrSjkJMl7Qcfe/IaSzZN1NQXZ
         gNpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220017; x=1797824817;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        b=hUcvNVb8k8/QB3lFd9kGAlMeUh+Qef8YCxv0u2ZJQiuP8A6LzcQA7WZGIxQxpyLhx1
         NU2ZLvj/dhDIjah4wiRAUMclSmU+YEPooiAaNzZjkEBLf+uDi3gBGBaIIW+seDHJUx30
         ICuVISFfQWDV5dIPNXfuyZojDcskj8UQ0QnDh0brMOefhxxECeMEkWinE/gWou004G56
         0dDQEzpcFqyNky25OkDALazK/ISj09CqWB2PLFlPomwknPH/gwVJ7L0s0BtxY34iw3hn
         pPkSC7Slv5qtfekyAsnCeRV8zAh18rr3T3RNwjHTAfh736071EVXND7Cc1+k1Lsx85TK
         M+Eg==
X-Forwarded-Encrypted: i=1; AL+hErGozn3jmVkXsdmL+j/nQNkBzXK/tEqrGNTacCOXUzjyOBTCIR6xQcoQXcByoUx9yOw1s1N3GAQBXdkTg0kU@vger.kernel.org
X-Gm-Message-State: APuU4Z+L+5c7up+eH+eb03mdfdykCsa2vmjsP/OXizvBazrUORFsL7pp
	ZCzQ0lO5Ikdk8ejobsjsid/clsg1rOzmS+N27/PGdyyU0VTExv2uJzQF3XRUw2xUTd4L9TD6u3O
	FBiA++2aDbcIYjar35oXAy30vhd9B8Tw=
X-Gm-Gg: AZFdTZdsRSQ0lhpeti6F/UPjrCCREV6iWdQNYvRVTSGTsPyV8xj/Ax0G4/dqbhD5wlc
	ZyuqTPRPItvBSdWcnuhB3LmWXKuI3EYuaACCcWOaP7ypgD9d1vvJ1rqcmq0kTG6OQavcf2Fp1c3
	s7r0Kt1jtnOCsWmSqEa1i5O9MQRbb9jfnwmBoD0tFXJP3JiLsu3pcCNZPHu2phOE24+T8av3Vkq
	igksQteiTeTQc6kFdKyJnW3lPu57h5ncEHBZAzTfQi23RISm+TNrBbxI+8QCIoWye/69+d1buWe
	hESGwiNQN8RbYzKDF7JRJrEcunQnNtctWIUuRDmbfiyJm/ufu9As2H1/Ivgi8cn+yDcmw+JX2CG
	kbnC6yZubVrNtI0kOZKSvx8S1lN8g8TYWkXhGELnPzlAn+2hKZLyvg0TThqbFvdJiXFmm2vIkaq
	I=
X-Received: by 2002:a05:620a:7081:b0:94c:985f:d64b with SMTP id
 af79cd13be357-94c985fe92cmr185677385a.62.1797220017351; Sun, 13 Dec 2026
 19:46:57 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
 <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
In-Reply-To: <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 04:46:46 +0100
X-Gm-Features: Aa3M54pfE8PpCQufWfq4_IPd0EhnPf3sKZjRZ0k4XstceRlGkGjtDHIYyhnu4i8
Message-ID: <CALemegGHab37HuaOQbYy20j-7KQfYt4KYx54FpNCmo-fmJa37w@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dsi/phy: Unprepare iface clock across system suspend
To: Adam Azuddin <azuddinadam@gmail.com>
Cc: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Adam. I tested 5d803e181196 on the OnePlus Pad 3 with my patch
removed. The DSI AHB clock and bi_tcxo were both unprepared during all
three s2idle cycles, and the display resumed normally after both
longer cycles. I=E2=80=99m withdrawing my patch.
