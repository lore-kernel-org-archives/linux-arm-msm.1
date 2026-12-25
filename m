Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208229;
	b=wbS1oAjtKT3nmxwLYEM3dAt4XR91aCKf4etUggxoWkEMehoJvH7nK6dnjlXpV4KSUFMz
	 6UACGjgicmc2XAJCTqlaipOODbTWM4PHL+3x40qzcQJzKgA6vAqEn8s2SomIqINmASnnz
	 Elodv0x5/TYLIOyipoEemix1ucfmuhXStQPk6kSewOOWStzxzcuIq9BFth74pjICBEHP3
	 Wzmp65DPGM1MTBpx+jwmAn4WedSY1My1CzZ0CJaoS94Ab+ub94/vsaTyuK5hXkEg24K9z
	 DihDwacB5F3jDE6hSYH2wgy+alrc87wwTtV4qD3doyO6yAWJbQwnEW+xJKXCUl9t7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
	b=sZAAPFshDAZt0VcugSPzTzKkaEmocSTBZCf7mo3il554mC4diZ5Q7GjvRzhQXyVcXbz7
	 XMqyUf5le2SqVRu9aCgCc2cwrRUtl1lrPjQYlG1MPLudt0fmMZgPsSvJCLVW7ildA8S3u
	 lm6YI6yC2yjSK+6F6V6N44YEFwaxRTg2l6Lx0rocJ+VdPaMk3HGZJlsTFCHeN2cRYeYnz
	 KiXJ6BSJS/SlnduGjI5r7mjDnc9cOXopA9DyvbHCshCiopXzieV1qnjxHNJ4STtzl62gd
	 oEVT30jKqzF76D/Zjq4dO1Lg+q1/M1CaQzvvtrdBgi0PIVCDAK/OD2yPBsHPjkT8ohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n9FW/0LG";
	arc=none smtp.remote-ip=74.125.229.130
Received: from mail-dl2-f2.google.com (mail-dl2-f2.google.com [74.125.229.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C063606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C063606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9FW/0LG
Received: by mail-dl2-f2.google.com with SMTP id a92af1059eb24-1b345449fcbso690253c88.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 06:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798208227; x=1798813027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
        b=n9FW/0LGRWuNs34Z89iiXzCiLHQezUwg3kz60QSW2ggeUzxqLUWQAB+1QhNvJHa3vL
         zoowmWUPGANBDVIYeOmXGjavGF7ejM0Jq8MRJ6c160fJ54tyU4ZlodVr4JoL/v+6dsyw
         hIZvEXqvS21CXdPxeYHCs+5DLBEIM4oWntjIfoS+Oboo7phuQdGNH520G1UwgLbQP0qu
         Xs/wnmX5Bml0FY4hw819AA76fegP+RVN3LNdoJCwziRfY+FUlPuD6FGW5xTsKUeEK2PZ
         lKwmwpWFIMSYMrBB5N7cBxilNcn3zfWUPpQ4SuK4zZovW2xkOuCXCdrVCOpcaMKHxoF2
         gHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208227; x=1798813027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
        b=pLm2slv/jiPaKo/v34L2aZNQ0Pd+4dn+sCUB3ghxsOxbdoK6tE3IuC+jVgQs4nv9mX
         vMhpLEhdRao21sJqZ4/wQ8/jSOeuodxVb9D2StDZd40GlFPp2VodSFNIwOF8K4o3NoVP
         IuVudjbxV9OUaJ8rITWbRa0e1rHedyjffxuiinYiRQetnJunguEr6FfeomaHm444chkV
         hbKJE/lVDqNRGlZ37Vk02K5pQUfC+uOMj9o0xPIZakS9yZMkw0Jn2DAU+Dp7EuEDUUFC
         QVRabs6nnD6tSsr0BBrVW6DwJ9sPZBGWb1R9wVJTphlxJjt8jNa227d15Rr6tt/kWolp
         nqxA==
X-Forwarded-Encrypted: i=1; AL+hErH5l6OprgLwRJNcUeoP2TctlzXiJNTnZhGVPXP92C9M/sUX5J8Y/6xoxsCEBXFIYtjzaayflohEIUgOdVEo@vger.kernel.org
X-Gm-Message-State: AB4q+uFTKo4RGUiOhnpC53OdAswff+/n6tqRFUZL1CEAMhi88TroGeTq
	hw3Ds5NrDIhiVUmE0B95ikW8UO551PanqlDXkJQhQogxKH8YDgrffMlF
X-Gm-Gg: AZFdTZf/p4c545UUaDobhbdclK4gywZS/kkDb3a0Z5bUtL5OyLhaQMgK2PN9IEFCtPe
	gqDyJLGD2KSXNFdTWbMR1EnaFscPokdfUeQlEr+E4iSrr7rzcLmGRNJLHxSx6SQSkgacbirqKe+
	4U4DfsDbYPe02iqNzxD7Q6950N2UFKYPyFbntP6FihQjIBM0TQ4W7ugBvG2XNPe8SUJ5vAfAZ8D
	J/eVavT3JfNhxDV3u9jilA95wgV5CcqXqdPuB9FdUXYVUc2Mz49n/ca1MMTOcNqikMvt30Y0eJ9
	Qs12JFEJ7UwLohiR/hihwlDEingVZ+MQ6bhsfls/4Kyw9jKjb12jalX0UHpgF2aTDKTiylMvHJb
	fCuLCIPt/ANCUBXtXyHQ6l18ZyMwXQVyhncI3ylzr908xwe6ZkKpCOx0sMoAyCh6QwkLgcxWtsG
	Lc83hNuYzSGOssOt2FMTYEZ0Rnpt8VPrJVFakCcJORt0iDYKcd+QtBJjHyxayTP/Kseoh+9leBR
	G6uG1x4vgr5E/g6a+Urprz97oFF7UM6aPIW+jNJMoG5LJJ/D7k+c63u5ycCZhvZej8lXcsZaC40
	eL87MIzHwZqkheAZ4G9JNPAVOrckbDP90UDAsqPy8eMtn9szmwvOuGwsjHZuU60XsiZN6LV6Oix
	Rt/i8/7fOAtb//qvl
X-Received: by 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38b278d05d0mr16050280eec.14.1798208227261;
        Fri, 25 Dec 2026 06:17:07 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.82.61])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm25461624eec.23.2026.12.25.06.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:17:06 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: krzk@kernel.org
Cc: abelvesa@kernel.org,
	andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	sinofsovereignty@gmail.com
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
Date: Fri, 25 Dec 2026 14:15:28 +0000
Message-ID: <20261225141528.3199-1-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179818791250.33409.8045880435910108462.b4-reply@b4>
References: <179818791250.33409.8045880435910108462.b4-reply@b4>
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

On 2026-12-25 09:38 +0100, Krzysztof Kozlowski wrote:
> This is never part of the commit msg. Please read the docs again
> instead of relying on LLM telling you that.

I'm sorry, I should've cross checked manually. I'll clean up both commit messages and fix the sashiko-bot
findings in v2 after re-testing on hardware, manually myself this time. 

Thanks for correcting me.

Regards,
Bhushan
