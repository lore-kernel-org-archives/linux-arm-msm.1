Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274769;
	b=Collqvq2z5sgzlEYgh+QxN+QlvMB4Pk+YF/6CgZTrs+a17rl5Vayr3Eh/1LSZco991Ix
	 IIqefCR38yPOrEcW65xMDjhISH71G6H6V3ge9xUM4wxC23IDf+SL6U63iBlaorG0c68RL
	 GoZrDsTIzPTnwRbeGFSvtHk/gpkKOrrP9z9sruI0Uo6oTmFyRyGYwJRck3cTH7EHOnXv5
	 PFVUTvOI5bFYTUXeu5MI4yurafd+DMesQJiS8CMI81z6EQZmeQJ2LpGGHi5BpMfhkhWni
	 HE9LrQfznmgE71uB4ID68azTcqOJ5ucUlMqH3tuD9i+8sLWpatcmhpee5LbyyAAa2Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
	b=A3kPSoipM0Mq3GYdJBdu6U68LKPUm976v2o5Icqnzq5Mwxlx7djcO0X5/3OM5qV2NU03
	 gbrughJ6IwvJ34S47Xf+4hbe7cJPU8INxrNthlGxqXlF9iUzVswTBLq4WuNxXs/6LSgIf
	 Bx5A0/b9MyrvBFPsoSnH3gZGMgHzNCRKuC1dxQwRj2iGKD+YVu3hcih5W8pds6HZvTJm+
	 nJjK3CV/09P0ENs6a/U7zHxj5fFlgutLOn91DLtTIiKWnzU0YnxghooERUliWZDsILiyV
	 uWInBMcnuFGg8hIVmZGq7INo8aGeTgtXyHKeOkWcvhuB3/Czn5rq5ywyeIay0KkYUgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9C7606A324
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 18:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9C7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b067cc4bdso257125985a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:59:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274768; cv=none;
        d=google.com; s=arc-20260327;
        b=h2sMLCzXwHqhYQbtOaqQQpQ6ulnRucro0PttgK363yxG/ZIfhsNuK+GKT9U0R72Q0W
         J1AaBpyZr/QpzblzWUj7EtUHNtzNX8HDBxK7tKX9ujplX2FH8+v5hCsdB2uKgxUEa78e
         ZI+DUlXuxSfW98V6AA7C2WRr4M3MnBitGINvIFDYiHW8YPyx+OT3Y9LEA9KHwbOfV5Kv
         +bjDjhaFsHx0Lvf7p43qN9lGkZvvPW5JM1JpTPDepgMK+/4SRDqQXzTPgyu8errb82G1
         vC/+W5i9FzPnHH5cZF4fl6T5Q+v1OKm9nm7zDvTYKJt2NobQoAOLTv9RADQKmpbLsln6
         rPtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        fh=wc+mLFHncWHcOLAC/eq5qvK+0xQtxrfSafung1NCApM=;
        b=AO0oubjiszQmoHVUkNuQzuAj8mLmOl1E+gWEyPj8EErazqgss5BRDH3OW30F4Qomo6
         WPKx/2Tkc+suJESDApY5jn8gHRB+3GF7jSAXctF+WybdcG5C7DNbCf5oR1/1fD/PmY1Q
         brKhceTndumI48kUk9SmMBYMrPPxqL/pFOh3WvHvp5dVdFzWiOMVzmr4VEblxxauDIyR
         m0me5DnNLmvBcK1gy4QczPYdefOOXi8kMk5U8T0QHQpHCzqu0zF5rweGArYbGcEVLdbJ
         vGOxjvpYMwcZkoXFhJycLz2y38Y53U+tivJK1dC/9ECD98OXnNRUXteH50yQ+jlRjkIn
         SdgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274768; x=1797879568; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=Kvz3pFrYCRTzgmZK4l2ziqov09TwVhseWQOrmVA/qzjmck2V3i+yrjBB9LhG1141QH
         WqJLQ3dwiIAoMzFkMhip/S/eWcyT55/lKf21FP1ExEsErl0L5JzO8AZcWyZq5Xkz4a+k
         NbNwszXL/5o2/8fH9Me67kdJ5bJ6MdlsLLSzVABmZK0t1hhAVCv2sBf+ijN2/Iziy8Dw
         4m7e76m9MvEpnl8NjYltvEFThcOqZby4SQSoHv4Nm9NoaVmoaDkEFaMcrwkV/KLtRVYI
         /FY1Cpi1HgY+MqGiFTXV0LDA1UngJKczeSzHoDAFqYMMgjdRG2ac370xC2s89JKlgvNa
         m0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274768; x=1797879568;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=lPelGIaYal0xS+PcJektlv5lhEhuIf52+6Law1Wc5dv3sk5ph95Myfwhcb6gqEjM/a
         vyWpJlz6wpmLpudAeHKOjGGddsK4uv6PoGV6XS30CEZuNSVKDCL95T6BqjurW1XOn6LW
         o7j9v4hJzVUWzu4UOZx+NEusuazfChQJHTgXmgtNAdtBdcGUvOJseiS9IYPetbYMCkTA
         6yP4/LwZZUqJWF94Ofrt+v+iOS5yMAGK12TO4ocMjeUUaqQbrc0Vd+QpBMxbu0AAq0HG
         G9bMPkkethd0UeKJHVqKbn2GoueE+sWwLTzHZM9WjbGQO01fRfMUxI5Rx5SCg41TwM99
         Ooaw==
X-Forwarded-Encrypted: i=1; AL+hErH1JTHDVXRaAyn9SmI0HCcFiFkKGP/nm1ewInq7htKcDRIfRpZ6WYx3tbzUrNgHk7bccs7hnrWO+e3pBWvJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8/lxFBsBTX8nPZGmjjnTQD5F4xxuRX8qKd1dbXOrmar3YQtTkk
	9QNSwSEGQHvuRrrSwuVOtkFEmMXXs9nEbwcpA3METJ1P+CR902PYXyCFSXq7Q3sD2B8xAXUy5JW
	FzgtSOFRkrBfdbKjif9pei0ZXPY7UMx8=
X-Gm-Gg: AZFdTZdnleO4ds5jgmzqXpw7K3Yv8MCH1vkORJFJ1w7GFjvc7y4r8T5dwv6nyMNdfdH
	abK2AnLMesElqzeVRlJlpcDks+ufjwC3lduVr2FIbphwj1LWSSK++64dC7fVz4PKnve5PQuV+bz
	EjCypGKK9ptO4EA6+kuwtSQ18uBvrfFauU+IR0qBJIJrl2HxHarcvGu/KiRcp8NoALGEtT0dGy7
	Bsut05LTAKVy/HLs8DnGMhn59wr8UJROs1I6HgKUf0RJpChAbMVjxGxZ3BURL1TwNnNjTd0vbWG
	IVLBFBcTjlIxt1Fej9foNZcHaMg9XPFq9/uHfT/WK8KvdRZZVLr1y2RfkzEdV9HTkenFyErQHPz
	FJMmlNHW37dMuPAni1sF0GjDKWOBPVBcZGHqNEPvCrqQGT5ARXytNCn9fkSaNquJUHSAfFFTMcA
	==
X-Received: by 2002:a05:620a:4bc5:b0:94b:e58c:ddfc with SMTP id
 af79cd13be357-94be58cf0bamr730951685a.14.1797274767950; Mon, 14 Dec 2026
 10:59:27 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com> <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
In-Reply-To: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 19:59:17 +0100
X-Gm-Features: Aa3M54pAASRsyRnmBwvuZIiuQAAJJblxgWfcpV6ErmBrDh5hrWUquELf-JTe1AI
Message-ID: <CALemegGAJP=ac149fa5YF6DcWo1YOb1ykBfpQQ4aAWEPOfvO7w@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan, Loic,

Ok, so I will drop the clk_bulk conversion.

I tested Loic's pm_clk v2 series on a OnePlus Pad 3 (SM8750) with my
CAMSS patch reverted. The shared CAMSS clocks were unprepared after
each runtime suspend. I'll post the full results on Loic's thread.

I'll follow up separately on the two icc_set_bw() error-path
fixes, one to undo the earlier bandwidth votes and another to
suspend the PM clocks.

Thanks,
Lorenzo
