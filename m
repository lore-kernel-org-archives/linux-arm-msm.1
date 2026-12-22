Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958735;
	b=U1y/n3SBCQRl6NvsZTwZmw6MpMbTz3N395Zt2ESpzAXE4UerQuqtIUfSGoQL/jQQ4XUZ
	 jU02zSRBr2K+pnH/nrqF8s3j0jizEvPab4CSD6TiwANN/cbrTYqhz6xRO9mJd1du2te8m
	 v2ejQQMDVQtDJZ/Bj3zOAmx32zPQOcg0/Tam6U9y9fF+JaZo4pDFqkQTN4+/PXR8OuaLU
	 KZu8F9qxBHiyVQ0K6xwNpmQWkuOXAWbITVRMD8vkPvmRAT797DL0h+bJo33maLXXAZbqU
	 6zJMm4+JQbkqwQ5sLjSjwsIysPjCl4UvW6+f27FqP7ftzepQ/AbzIoFwhbD814hPsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
	b=jlgPlIY9LNYz//FHF5G3ZlcH9uZMdrhgQu5FQAe8VJCxCBtwLPgSZ5q+S8jnU4ldJHSw
	 lhur85bSUz4WfzpnmrDsSFl3q3kVGzf1q7ImiNPx60VMoFJzY/WIj27SRKCTHqKe4yRF7
	 ulXartF35pRqneejUDhS0lr925stMtaA+0pebHD5S98NlUBFkja/5nGe03XgwrBbx3cSd
	 kM2A0BFXJKiXv6DxfNF0ZdVNY2DZbzZqnT4pcaK8QbpnAX4Y7gNayLp1N60raow19xoO8
	 LeOpBcAP9BN5w7+6/KUXo7Z5SpzCnvqbYRAKYFeK/sCQkqGbsx6ASdISZZne76+xVqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qWEzI/9J";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD45A606A33C
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD45A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWEzI/9J
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1416727c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958734; x=1798563534; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=qWEzI/9JeaJf3OORVjYY2brrxSTA9IHzG5K9HxmkEW7zIOx7j73FEFVL+9Zt6oWqVf
         RnUsSOGDMMg5O1sLYxWFS+S6IBgAOIY3PvPO1NIFdWbjNb8Ow2GqGZXgqe2SLIY8WuMw
         lWk4UbNUQ1TAinklukWVD93JIYh7UNkeNDTy/gJsvzBTnnD+pkjTc6E7ZkQb6rGKnemP
         SJA0Di6XyskieljkhVGsVGEbLrDIjD79DNvY9uqs7vsdsbFRiNH8Bpa3QlxEMMB4YOoa
         q3hwO5aYT4lhMRfXXG/hhdbZ68ka+ubuc9MaWAbXcp5O9/Tb6B8PtjKuUkOhWHXazMQv
         gIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958734; x=1798563534;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k2xn48jVmrjYHA4Xx53Exf2DWdjxqJuV1pH1aCwuX64=;
        b=QjSnCrcUFVHdBlXctqiVLOzGxeSp0vQzgBwEYv+9A5XWuK6tpr+hzLIJMEOxP2Sy4c
         LKCp1sRoJITTgGvBCFigSmtYJ6tOzuEO00Gtz5eg71cBAJNRXlh/QxY3ccWT+V/Gb+XK
         L8NkYBhj3qRGzbmVpLDqqQ+61IJDmfRP2cijmm79IN4LI8kNRlqNM/z0U16p+i0lugHx
         OuRvjLJY1tBNRggcbZNeKlAqG75RsRr308xSXYpFiIAhFxFTE9H2rW9ns3jNTGpuxXNh
         UTnL4qTu5HwPpmQVsV85yQXnFkG5qk3wDjJVYrkszjQj3LyNrdYzsmav+LhbJJkvdHJH
         iWGw==
X-Forwarded-Encrypted: i=1; AL+hErFOXXL5+gPcB6ECL2krAYj115qAsqEz5KXMDcyDQQP9MECzf8t78vbmLC6A+7qLljEPDbkbmWVCdeiN2VS3@vger.kernel.org
X-Gm-Message-State: AB4q+uFLx+vLOrJ+c0DnkmQ0j9AYifw6VSg2pmSZFocbG1EmQdlatmZR
	/JRTWgYZySxGUIH4RsgzmRST8SXSLB0vWOaKN/usaxx4y+7+kVoNiAJP
X-Gm-Gg: AZFdTZdY+H6tuzUWpDk8x9y6F69hxkFnFMkzpDCJ1PiUvBoixSGSsUNWmzMLVO617mR
	lMXYnX/Iw/kMaq1en6Jw5OQQCtnko72h6RYtGZvCbfQ8knMIHHR5bzPXshQnT8oHyzwF2RObZY6
	JpD4QASSP/74UU1rBzJcMIR9JSI0TiMUK3Ib/lIn4wFlJEV3+ynGVqMizbsp5L6Xk9M2jCSpHJ5
	SZ9iIY07lheab9INcLGRkh3JnBmm/YKR96sWe5n6GhnndDqtG7bJO2HmxKOdtJcXBXwU5WDHKL2
	rLy+/nOeo2rOFCGMOj0kpQvK9UiaAbpr/nc9QrHb4/RrvOey5/0bGXRIVMjOt6xN21dqq7OVFCn
	JZB78UEJqHuo9zvScHA09fCLDL9rdWlL85xU64ehg/z6Sm1preHd4jIqrHmU2NdNO0eYPV3nc3b
	rXCutIiaezzsy0otd3MabdvjGpbK0aqko/OVZObb2bOMFUZiReicIzDQqG1uy9Wi7niqPpPk4E2
	t3nlXi7cvlb9V0l/G3P2WFzU5IlCLUzbWdxSzt7WjrBkry+syVG3q01a01ad7GeZLJJcGvOjDG9
	eLrNYMRrPz/pA8Pt2aUKEUSS0rm9Tsgxl+8fDWPq6afX3K9GLxFYbVLvOaB9EVHiIzsIYTkSP+P
	iiUTUQxIHIGstabpczrWQG+T5g8fTLU4vLb+HQxNc
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id a92af1059eb24-1c9b731bc18mr2302601c88.14.1797958733828;
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm23811269c88.4.2026.12.22.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:58:53 -0800 (PST)
Date: Tue, 22 Dec 2026 23:58:47 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Lee Jones <lee@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Julius Bairaktaris <julius@bairaktaris.de>
Subject: Re: [PATCH v3 2/5] thermal/drivers/qcom/tsens: Drop __init from
 ops init callbacks
Message-ID: <20261222165847.ahngT%mhudan21@gmail.com>
In-Reply-To: <20261217162622.3203486-3-lee@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-3-lee@kernel.org>
User-Agent: mail v14.9.25
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

Your commit message names deferred probe alongside rebind. Here is a field
reproduction of that first case, with the trace, in case it is useful for
the stable argument.

On an IPQ5018 CPE, driver built in: the first probe defers (the calibration
nvmem cells come up late on this board) and the retry runs at about 9.4 s,
after "Freeing unused kernel memory" at 8.68 s:

  Unable to handle kernel paging request ... IABT, level 3 translation fault
  pc : init_tsens_v1_no_rpm+0x0/0x118
  lr : tsens_probe+0x12c
  Workqueue: events_unbound deferred_probe_work_func

No module and no rebind: an ops table pointing into init text plus a probe
deferred past free_initmem() is the whole recipe, and it reproduced on every
boot until the node was disabled. The board resets each
time, and disabling the tsens node in DT was the only way to get a bootable
system - which leaves the SoC with no thermal sensing at all.

One caveat I would rather state than have someone discover: on this
particular unit tsens calibration fails even under the vendor firmware
("tsens calibration failed" in its own log), so the change does not give
this board working thermal sensing. It turns a crash into a clean probe
failure. I still think that argues for stable: a stock kernel should not
fetch instructions from freed memory while booting, whatever the sensor
goes on to report.

A Tested-by will take longer and I would rather not offer one I have not
earned: confirming the fixed path here means re-enabling the node in DT and
booting an image carrying the change. What is above is the failure, not a
test of the fix. I am glad to do that run and send the tag separately if it
helps.

One piece of housekeeping. I sent the same change on 2026-11-21, before
your series:

  thermal/drivers/tsens: Drop __init from functions reachable from probe
  <20261121113605.jDNtw%mhudan21@gmail.com>

It covers the same nine callbacks in the same four files and is still in
patchwork as "new". Please take yours and mark mine superseded - yours has
the Fixes:, the Closes: and the Cc: stable, and a tested tag on IPQ8074
already. I mention it only so the two do not get applied on top of each
other.

Thanks,
Muhammad Huda Nugroho
