Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819544;
	b=HVTVEtgH12vSPnO0zWcWAaKOtauK8KpolD7NJqZ5UaCVJDVO6JZbkjlirA0NUwOOy1jU
	 yakyjUeGDMrp2CWHl9tlXn47R/n5efXMQ3xZZErsfKhXgIhi408iSxv3oT5NoqUzqzJU+
	 w9CrA8fWljyAbRYck19I1pvB2EMnBJ1APEgJd0UBBSJ03tT4RMmBm0yTbDR5tvM9Go8An
	 RKLkdcsSLuH/SNrhx9QM5/TofzxZBYQ8WWL/KDNUubI+6e+gyWbrWLUdRUyp1u+TBdkjW
	 LHnMUTcc7hevTfujNVLm6YyK30AOc1EBn7rBwuEswqLsx5Y8t8qajbj49P2P2hdMceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
	b=EPJkmln41GHsGvJlGoWBSvln/IgsAxDJ4vGDLAtO96+K6WKwIFSk0cwvp6JlCP2f1zTS
	 nwpjjlK5F2VSH4UKeKKfoks217TruR55RhdK7H9P8VDBQgESK/ZH9Vff/w3TSjPGsF5Mc
	 ZLGLDU5Bk+J9Qlmaxf1JIkjRhrwF197nxwSp6LyifenmdRSAUYiUwPdrO2+zJ7e6Pie+H
	 I1xyEPuqWyTQkhhGvDG9S/b8zjucCXqJLLIKbN6bUIldz6mTmNZOKSRTV4yg+Sl8wPXsF
	 UtxtzOJPRHvVWg9yq1Zx2asDEu4VDgW4Ci1UBOV5MAXSgzssswxZS8nwNEmp7pd1qvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFtFZkO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75888606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75888606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFtFZkO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so7253815e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819542; x=1797424342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
        b=jIFtFZkO+IT/L9i4pRrPcj2v+QAXHgnp7ATb1Tdc1NMOCsHiCkR5cRGFFpS34LoBSi
         cN9rMHqP45IdvQ214XtIxYqZSD+Gv75LPfsQA8nyqh+gQxYNAdD2JRhCcTCKB3N5kqRG
         LLlLO+M/sPClq/zAo62NUwLWnmbpACrQ+uzgFgV2DRqYAhc7/agLCWxvj7MOaxMtYnMW
         su8CxSinW9BsCVB6zqcHJWdiSIkJZwWl/uCL4If/qMRAhjieGXy1GafWOvsYN4M1m4cK
         etU/1M/QJV0Wyu21mIoZ5SkdH8Eybj8WQVmE6OKtr3+GVwKGPp+Z62Ai0NOtfRA9X+wd
         wcOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819542; x=1797424342;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
        b=eNwVuNOL7fKZ3mnoKQeO+HRHUjfBu7r2LkBUwh4KoWBaNq55JqZGacmHG/8Js996Tj
         QkUBC1nvnRFisXKD0o00Jj7IsN7Rzb+2SwTDxzffpWIDFQDDGv/OYtQ34tMMNUPz+Ufa
         owPyckbEwPH/bPMULM6DCigOI+eeiTfwr8Gw8Xp/T0vQLeX0Bf2tJRWnRyqFBB5I4hxL
         nZ5TMINF+9IAizgYmC16CYFdPXhEQEq9mtGHgOXSPllIQbwILjD+aH1IoOGq9g2x6s1V
         u0rSjMi/3BZeOONUAVxqmOE1DKLdjE0bOg6wqeUClQEKUDueBYbdViwtlUone/bgvtwj
         KJ8A==
X-Gm-Message-State: APuU4Z9Zd8KQgYcKwjX9wcIWCs22aS8csx8tp6IOvUjoQrtfb6aWKFpn
	ZuBE69LEH5NDgcyuyx15BLSSpwONPWj9k5V/GeaO4Le0CQnMkn+xAZI=
X-Gm-Gg: AZFdTZdFXvzuNMUKoKUaCHUXJUYVnoPxpaJYPSwxK76Sr3jd/j889QyDUuSWsHpHivH
	xS8jbhWmC59NjF+jDX26mRRlfAjFpzaV5ZI59Xb4AyzPx0K8hmOcErInFmbCLQC+dpXQQ5Trr4P
	YnIbmsYlkSCOnK6jvzEkKtePVxpDWeFMX/8EnBQfXCJHpkcfuSLKxd5btRzjtmejSlD/N4Yv9CA
	APIv7Ts/bRrTG6O2KEb0V4i0GtJKGHM6JOp9JJSumq99CGx0zI6T2JMlBHpcgiSCDYPbTFRJaY9
	xZGZNIFQdsn7AUl32wrYy2mBTQewOv39X9/5tREhxEdKD7w4ruB6W2D/nklhDpcgRrAdajhrdze
	FJiWUHYEQ8rGeJjkVq06zXrGZ4QCJ+tuAsg5C9h18tjLdhtMDrSYh46SCEVZ5msR3XQOZFF1o9l
	VDKoYtms74HFd35uCGOZrBE+YWhj/qI5I+j8oOhbeGa/Br19UhFcTwoSlQY4g0D1NN4oHNRjxuS
	8cqHsD9BE3xhe+jmZwH3dFq6CUSJY59BcOU9peYK9BQshtSz75eW+jVaRLk1r8BI8G3/+zycE5K
	Si1i2LEBsugVZh2VtYYi8sAj/WrNHvtW7ysplsTlrrMA5nMZn1H9tm6g4QPBpMfJYF680ERowjv
	Fe1evW3PF
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr47380795e9.33.1796819541479;
        Wed, 09 Dec 2026 04:32:21 -0800 (PST)
Received: from ?IPV6:2001:b07:2ec:601d:4b26:1672:75c7:805a? ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm47266095e9.5.2026.12.09.04.32.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:32:21 -0800 (PST)
Message-ID: <c4965e0c-c5e9-4cc1-aaf8-04423dd58fbc@gmail.com>
Date: Wed, 9 Dec 2026 13:32:19 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
 <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
 <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Content-Language: en-US
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
In-Reply-To: <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 10:04 AM, Konrad Dybcio wrote:
> On 12/5/26 5:01 PM, Anna Maniscalco wrote:
>> Move the code to reset the timer and queue recovery to an helper to make
>> a subsequent change cleaner.
>> ---
> No s-o-b?
Ah I forgot, it should be

Signed-off-by: Anna Maniscalco<anna.maniscalco2000@gmail.com>

Do I need to send a v5 to fix this or can it be added when it's pulled?

>
> Konrad


Best regards,
-- 
Anna Maniscalco <anna.maniscalco2000@gmail.com>

