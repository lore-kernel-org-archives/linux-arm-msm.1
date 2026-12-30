Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644749;
	b=J5GAGV52/Rx4QTi74n0NSuWkO7Dkl4EYCDEJP71k8FtNfxuTkk9bC7PUA+VcyrFcmZ4g
	 5J/knu7X+zaxIbS2Xa3YDXaVEoO3l/MqA3uRcoAz0Tz4MwzGra8/PS3pUQVvCiO8yMfqq
	 aSMLaj2kBxTDeQOenMBfNkPdnLYr2MYTrMXjR6t3r/+30rIO/jcoZXmEcoWEhBseNWTHO
	 bXQtwZBzYArum1isq6yyLqjwOh9NynkQ/6aKY+XYHUuw9cg94f3IaDYTsaTlPLB8nrzmY
	 v31287Dy96OJpkctG3j0GCdHWeCGAgzo6ZivqbdCxAj8WBf4AFalmRTiueT+ugHXohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cDpdX5TEG5mKaZfvt1kBX+I7OJoHDoNXE1pITPDfm8A=;
	b=wxLpSiR67sB747uGbj+UmsDa26PUWN73h8owXW0Uk72G6K3/uS5rlUhjqGhJd0F/sute
	 DV4CCOdMu99QlMR60MLyt0DxAWzkInabGnk1/cQnAh6FIJncTb5Hm+5QQ2/eTy1Hcis5f
	 4X+5kK83Ow5qjTrbRPscVtZtPfZhwgb1jTlfYTmxhlrSGUB+ZreC82aD40/pXKD7aSpvX
	 Y9PDHTNMbGU2RNI5/IhOFccKWXKCYTQc7amB3ter2q0nM0pzZIu/TTnwuNpLwPc4SRRAM
	 jpXRUtc1TJrX0PcfE5eFlumdjEbc9jRkSbKVn6Baamr+KpGXqL2/fvxk3PLmkBpDwPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsnIesln;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7C2606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 15:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7C2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsnIesln
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so66234735e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644748; x=1799249548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDpdX5TEG5mKaZfvt1kBX+I7OJoHDoNXE1pITPDfm8A=;
        b=NsnIeslnGuRvOhfYUdswaWwA5zr/BVxmH5NNFxAk5iKngsBPlZlUZg5a4GaE6Mt4WW
         picz1U8eVjzWsTLnuWklUL+veWnxfE4nUOxX0svyaUxrFCTdoEX+D4FOT0kGeBTuFzcu
         LljlXlpS1Md0brxGVoCqxwnu1Ux+FeOu/vUu5fXGHpl5QS47w6pyQHotIPDnnW4jeCD2
         ETuK+UJw0aMhxhPVJMhMN8KOMKY/VH6ASdcp6UnhBEkDzy3Zq3UczoGrU+aFG5G6MR8W
         enCA5ahYlrxReTRU1PVbwHPpFDhBtC89X6ez+7Lz+7yX2Q8pU3UoIRprcq1zagee/g75
         HfGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644748; x=1799249548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDpdX5TEG5mKaZfvt1kBX+I7OJoHDoNXE1pITPDfm8A=;
        b=LCcKgfzlJG1VlPvDRPsQubFr720TJuvXb6OA2eF2/HVO9rOdvCrK+yIjmsNkq/TKi1
         syACeno16nx0GLG16f/0cz26QgFwEQU6QHIKMdTXNTM8NncFAKozd1tPCVsfitN+yaUw
         MtiBAO5II/MYcNywwkL0l85H81lZoHPbiqSxbp17ub1thAekXiS2W95dpT2WKq93LNus
         0Sa0avuXX+7ftnXXg/rvGuCP8eGqHjVuaHMSDUdweeBTzOylMp3gs0KYEaI/LsFUbuwj
         pt2i4usw+XPKVMhN13jfkrmNJp6GZ1BUgsbynIvMbqvTluixTRcxDcsTGOUc/AgeXryS
         xUOA==
X-Gm-Message-State: AB4q+uFMz5Fn/QbZWrLovsoyjEyYwiLo/mR25xa5nAZONPC9tA9tvHnX
	+VLvOgxbWP+FFJicUFf+e/cYoP6Xzp7hAjUsIkZXvZNf9rZ0kuX3DbBN
X-Gm-Gg: AZFdTZdWV5/PSHFc4qS+yBmCnYa5PFe/K9gDOzwe1bysZgmUI/KD67P4uJZjMH14kMg
	aUzCgUldo4Avo51JKhfeTKnZUQ139kTtrAWuP/l5xjQ0Le76Zp2fj4etLVO3pGDFjcCtidNUnKi
	63lwrqNn6TiVvRX0GUr6wjIUzn4Tatoo+ks4iu20rHXN6oww/2/rXdgijbhTCcwOULf0l5sldT2
	Zg8n6r36CgxwOQ/XhIV+gNr1JFDf4utTEd6CW+CtmryMINeAGe9IpsjveeSzBQ66kLWiFQs60T0
	tQR5CaykZPlwwPGd3prHzoOOG3o6+4EYe500LTiM+QIANh02Nj+sPryHPkf/BANSVcYhnFLoMud
	XIA7zTPYDXgkE49QqklABiZS5lsEAfR2yycfv/xyOPkWYmUtjy/yJKwk01imsEhsd5b6zorKq1Q
	8uW+uG2IKCwHimxwsCBwMk5wWT7Av1yG1U6p4YomYlwaSsC25+yp0l9TwJw+cySKw46RM6/CVf5
	O5/bCCOZ6MA2np1Tix/txiLiMLr5f9JKzQe0gLgISurTovSOONTyplPUWuDczUGdNLwIjYEHA7c
	DhcfGrYechmapCsqRsGluVKhitsEhraSKxMuu9cBBSA6RbhBcdAIfja7TpFBnDPb96Ap5cFmDcQ
	mm4pjFbOREDgffjxlx9MdM6ZGMPdDv2pxvLUv
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr402527235e9.32.1798644747624;
        Wed, 30 Dec 2026 07:32:27 -0800 (PST)
Received: from JakeStone ([72.251.215.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm14914688f8f.12.2026.12.30.07.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:32:27 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Philipp Weber <kernel@phwe.de>,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: Re: [PATCH v2] soc: qcom: qmi_encdec: bound decoder reads by the remaining input
Date: Wed, 30 Dec 2026 17:32:13 +0200
Message-ID: <20261230153213.479649-1-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292840@kernel.org>
References: <sashiko-outbox-292840@kernel.org>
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

On Wed, 30 Dec 2026 13:05:36 +0000, sashiko-bot@kernel.org wrote:
> Does applying this change on the current tree break valid QMI message
> handling in drivers with undersized receive buffers?

Yes. That is why the description names the two buffer patches that have
to be applied first, and why the note asks not to apply this patch on
its own. One of the two is patch 1 of Philipp's series [1], and Philipp
wrote that v2 of that series will carry this patch in place of its
patch 2 [2]. The other is the IPA patch [3], which has to be merged
before this one as well.

One detail on IPA: a request with up to three of its five optional
fields fits into the 20-byte receive buffer and is handled as before.

> The commit also carries Cc: stable@vger.kernel.org while the required
> IPA prerequisite patch in the net tree is not marked for stable.

Right. The note says so, and the comment on this patch's stable tag says
that two other patches come first. Philipp has suggested a stable tag
for the IPA patch [4].

> In addition, qmi_sample_probe() in samples/qmi/qmi_sample_client.c still
> allocates 7 bytes less than the longest test_data_resp_msg_v01 response.

The description says so too. The second patch of [5] is the fix.

[1] https://lore.kernel.org/r/20261229114547.322819-1-kernel@phwe.de/
[2] https://lore.kernel.org/r/20261230104810.549508-1-kernel@phwe.de/
[3] https://lore.kernel.org/r/20261228-ipa-four-fixes-v1-3-644f89377e7d@gmail.com/
[4] https://lore.kernel.org/r/20261229113745.322359-1-kernel@phwe.de/
[5] https://lore.kernel.org/r/20261230151903.464729-1-bsnmyt594@gmail.com/

An AI assistant (Anthropic's Claude) drafted this mail.

Thanks,
Amit Bashan
