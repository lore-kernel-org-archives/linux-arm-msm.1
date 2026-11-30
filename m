Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006649;
	b=xHh5hVR7c/4t9TQ5ZFthx83xO9QL1Nm19mMnKYswshbTbyfoC8eiuhKbb1muIK2B0HIs
	 XEoMvGfKQJZ+LtAmTzTiI90Xdtw9LwpDeY/I3+8mVGxognSnjz9/t6+Ts9B/rrN+yzPAr
	 h9MAzcM9kpVPQ9lridBDvMdoSKLgVhHHxWvBmBeMP0N7wPCJ3HxI3sdfwJnBzujzpCkNo
	 jEXlOZAOt43uZUCVpPVN/sIY3GxcMvCQ2Fy3yxNi1J3TrwQsCZ2+kCwqMD+lhd3lyJjRn
	 fqazhpU6SDXvOyMnn42wi+ckYJpsW/bqOzwVeN8JgMReF3sxFILPMcSqjLx5SiPmBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GhnGbtNPCt2aSFqIPPVa+LuCV1CQQ75akMXiTPHLpOE=;
	b=0okMfydmn3X0RF6wzTjvdMmG4IRGPfRw6Ltc1zN9+m3VONV/WgHYDwTk2ejgKb0ZNvgi
	 CB0mburGMMUc5e19Vts4RSxopnEggL0oS9WxFzS5cgrsx1fWwdDht++hIGfm4ddeetrZw
	 iVg6DtrKT35nPWW+67xiGFSMpdqb4b+8Qy/0dQ+ggEAIddv0Ux7fRnrswZLNvHrJeLAJq
	 OOqeo5mqCkQ+exQZxxS+dmiNMDTNHJPCU/Of2bMaZJtCfmf87cCjBLfpDkZmLGtGp+LTU
	 JC69KexOJm4OiMnMxHVfMTtjyAHmSYI+9lTfT7cgkpn/rNCOwSYNCgyMFEXw3Dv0IQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKmrKy14;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B1E606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKmrKy14
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213922de73so82545396d6.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 18:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006648; x=1796611448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GhnGbtNPCt2aSFqIPPVa+LuCV1CQQ75akMXiTPHLpOE=;
        b=EKmrKy14/36fOSfpsO4CrE+/1rZLf5PiB2rGdyL1oBgnbZQn12cudzw503BzWYEGwX
         ld9WVwSMSkoI6Y+1+qcMjO78PmU6KlYDwi81XacMda0ieEMl7RNdvk3oRv5xhpq4ZWg6
         ZsFuTDxDc2VsC7yAqJ8aA6gkHiSpE2t/ZUIgw5wpAIwWTwzh9AitPqeprl4hGDlUWCv3
         osCxbk3yXGR4tz58HAPEadbnRnLkzZ0autJlnMakjYF61td0nzswDwZdO0F6r9UEgPQw
         S+bO5XGUifikhZbcj/fRWbjF9J/fL5bKJaV8SNA+FW8y7k9xmQ7QDqqicOfoQWf8ZCuJ
         TM/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006648; x=1796611448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GhnGbtNPCt2aSFqIPPVa+LuCV1CQQ75akMXiTPHLpOE=;
        b=Vy4Cvf9d1xj8Vg6igR7Q/YVN6WhMZaki0BuMWKJvSRkcJ7ZAswL6xmXcbU0lXoA6ZV
         E442hvj2x390hjVwh6vq4ahkSNW9IQzFia37Vdyu44zUFxcpz4iZP/zb9TA/AwCDf6Ei
         64Hui2kXSYhvBaBT7JLpPiPgVt7IoD6Z/Q8B/1TnEmgCc2MNueq7GgDRYJIT5ONSJ6wW
         +y2h0UgPdrzFSa80M6qmf9SZn+eQi2blOrQwDB7bf5ol5dgqVoIQXOXHrmu1y+9YOG4R
         NYN5bJo3BiS+s+GyTU42vLLyAvHMjvrUTt2yeDKQ5PWsu6MvB9DX+vUIzPTcoV4CdR+E
         utBA==
X-Forwarded-Encrypted: i=1; AL+hErHRkFGkmf3G9Rk9b4JH/HNODjW1EllM/LWfAk9nIPBniTMFkiHPq9yntKJU1ZYqOzCG0fIRHxUuJeVQMsUj@vger.kernel.org
X-Gm-Message-State: APuU4Z9KE+visbFJcbonFJ6dyURMldnfe+lfCz+vWyrejOhEIOXmaW2y
	rit+By8cn7S6i0VTomxWe2xDBdgeI8dI+wxzl5Q0wukgYN5YBSJqshdq
X-Gm-Gg: AZFdTZdAs0eymVQEJR7VBJ4KejUbxLQ4y44QDX+Sf32rePNgYJnluV2HjpoPMLLgWmA
	MVd3sFRxqrwK+ApIhMoPmm280wzmcox72l4Js5IZysVXMRmauNxhAc/MTjRxnLd08t9/3lkd90K
	NG+EuY4na8ndo3+fi/U4gaAuQJef9nRc7y9cgkaLEIAxMR+s92JeS8DYdHeDygoaAPIixwBwgSl
	iwz8E/sn2icPD8XwFkLVgkQBEJ3b+zoknAAffTs3OKSIfckdO+/BNltxd+qmFcJvubZ89icH9+g
	rHUDCT7meIl1icI7YgHQyAFmkYOnngqu2g+5Gzbv/xsxyVvolfWz1/Dtit7hqNJ2NDPMlWQyXHR
	7QpLD2Siy9me5Pl05f8VDTpuW8lRxbdeJt8Uk1zYlpNsnVsH6xBeTPjMmn5gRRZ2rksKtyZJnC6
	3T5Pr4VpvANmkL2cqXMEnQ+s7F2gz1g4bDQBmFP+iHlgvPBnYMdlAwVVtMt5CHbWE7ES8A9tT7d
	L0Uk8gHNUB1c5CsXCLub8tErdRnZI+/KNqTwbLz9UZafEL4GBeBZbS/3bEggEvWWWrdxnOgX/6m
	7OikYQozo+cisMUQPaAk4vONwMCBHg==
X-Received: by 2002:a05:620a:468e:b0:949:6ece:8ae8 with SMTP id af79cd13be357-949bab7df0bmr6202524985a.71.1796006648457;
        Sun, 29 Nov 2026 18:44:08 -0800 (PST)
Received: from itsalwaysthefirewall ([2603:6010:6500:1713::1718])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm2445039385a.35.2026.11.29.18.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:44:08 -0800 (PST)
From: Jarod Anders <janders7762@gmail.com>
To: Maulik Shah <maulik.shah@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jarod Anders <janders7762@gmail.com>
Subject: Re: [PATCH v2 2/2] soc: qcom: rpmh-rsc: Skip read requests on unsupported platforms
Date: Sun, 29 Nov 2026 21:43:45 -0500
Message-ID: <20261130024345.492037-1-janders7762@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260911-rsc_read-v2-2-98675c248278@oss.qualcomm.com>
References: <20260911-rsc_read-v2-2-98675c248278@oss.qualcomm.com>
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

On Fri, Sep 11, 2026 at 02:38:14PM +0530, Maulik Shah wrote:
> Skip issuing read commands on sm8150 and sc8180x platforms. For such
> platforms return success to the caller with the resource level at zero
> to avoid the caller taking any action on error code.

Another SM8150 data point: the Microsoft Surface Duo (1st gen) hangs the
same way on v7.3.6. The display never comes up, and the log (recovered
through ramoops) ends with:

  qcom-rpmh-regulator 18200000.rsc:regulators-1: failed to read VOLTAGE ret = -110
  ldo1: Setting 1800000-1800000uV
  WARNING: drivers/soc/qcom/rpmh.c:425 at rpmh_write_batch+0x17c/0x298
  Error sending AMC RPMH requests (-110)

That's the PM8150L (pmic-id "c") regulators, then ldo1, which fits
Dmitry's finding that the ldoc1 read is the one that times out.

With this patch applied on top of v7.3.6, the Duo boots normally again.
Both DSI panels, GPU, DSPs, Wi-Fi, Bluetooth, audio and sensors work as
they did on v6.19, and no RPMh timeouts are logged. (The kernel also
carries out-of-tree board patches for the Duo, none of which touch RPMh.)

Tested-by: Jarod Anders <janders7762@gmail.com> # Microsoft Surface Duo (SM8150)

Thanks,
Jarod Anders
