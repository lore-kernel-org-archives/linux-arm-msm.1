Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385634;
	b=twbi8XM8+znb6Q5/NjyVtMPJfy81NT6zJgpBTpKB+crAE1C+HHf0wO+ThVIOG5xYlBP5
	 tych/QCAonseYjGSf4sSZl0Ba1piNNTNt1JGNUxzknf2A9N5E56hLee7L6XjevN9uXcDy
	 61/0tuddF1Xi19M195GIaRY+ZUnoloJbIKtvxHWOzlora7DD0EYKsYuh9IbRr4VmnmWab
	 0MIMQ+rrvZflpFi3ORps2fptgFcp+YyjYWp41wE6jTXmZ3OXZ6/vdTu/RYXfDak6DT3EM
	 Ed+OMlMs+jbU0qf5aK1+Yhu2cMHuFh/sdQvUtfa335+CTzY/jxEO64y/sjAApf0FP0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
	b=t/DlVBBf0NTAs/rBAll/sBYvXm8x1eFqXN8JdbuqARIFEfTdC+rsBX7xM/RtT7rMGRrw
	 fCegOZrj4mMrKExyvtgbvXYpxCjUhyCTJPsPHpOKIJfvEWOIGv9FTOmY9YOjFh8YXb1st
	 +Bx+DxOeqfKnW7Vzi340fIlud0+Y3/Mh3GyLu0yO7wSlj3QoLLax0GD4CxJv/FHSUMo7h
	 rIazQPEy5sO0/UE4tbbmok2D5W1awaH7DoQPVcoTPU7VBD3TSHowsavmB3uJRSRHCFfir
	 /6/v34YcAkRMgU6k2AcM7ayMSF/r8ig3yjp1pMYh54MeG4FRSGiCuJeLeITbSNOq/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPokM5U6;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAEC606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAEC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPokM5U6
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1430eec0070so69231c88.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385633; x=1797990433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
        b=TPokM5U6znyUsZF8XYR9s3t6uzF4IdcZN+XI+XWdc7Z2kNnZbB0YOikun4pSshpFAe
         gi3kdJ9X0juQ7jCXA36g8VSMsOk/K3f8UD2ULtxaDZGKvaO326tTB2mwgw5a01RtE/My
         /FnSLLbShck1ojM9YIU0vHl+0lEMNfO4UhF6/W34C30ctHGOziHhKqA8fC932EsDpY9k
         0CPcYR7qChfboVGVrjPyMNm0HcZjvTOBRjU8IJ/Ip3pDUfhW+np/wxZAbHcSrzc+IByW
         wsuAOq1Vm+NKxpD5SBLrw2P9kpqLYbTvEjUMHmXXG5BJuMMMm/2NBqbQELWE8TRlbiyd
         7RSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385633; x=1797990433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
        b=QzHAG6/yrMIXZJiU6OfMrS/Stloyjmiyjczy9XHKKxG2hDUSEHAqE+63s1f7QhrLnD
         Q4GOQAj8D4rInfm0e96JLFkyA9uiHM3bj+1M+GaElMY+0qhvU3HE62oCwjLZSLv6T9Ko
         n0GJV1ZW6GT6TRCkpGQDPihCdMyqhVPFaOb78hwKHkGJUvM0UwTd9gR+w52REAKYl/c/
         9bTFpAT/2F28vFh0tPwLc1Ujm9mvln0T4BdTyYXh/MnXFyRKsQks+X4SXSkO/DMKh/1Y
         VHXxAwI/TSa5aAS2Ycf1V7NohIIYhtOAp0JcaXjPbSX+4YFh0g951mVICtOc6LDGH5nc
         Y5Vw==
X-Forwarded-Encrypted: i=1; AL+hErFoXdO1KcQiiEI0A7DDp5j3TWc5PG2dHEZxSVub/AX82hWo/xDg3WgoFm7BgKTm6YGkp40yQuZSgsLXvuU/@vger.kernel.org
X-Gm-Message-State: AB4q+uEllaEZCu4tcV60IBNge6cRcbd66GS/HDgU2Ni/2Yd5aZrRBFxR
	UJLwjEpz+Ue1/o+WxSXZ6HrhEZ+K0boE+H7pgzy2yIqpWVLcJlp7dU7i
X-Gm-Gg: AZFdTZdFpagDhpzyAk4d5vdfmUHQLdqOn20fvZEntxq//lGCOAPcnQycM0TSJ8RKCfu
	+txo+bPJ36xONWLh+jtz5L6QSVccMykIuHUpafy25nQNbuK3HwMHgyZ+Dg55glroD7HoY4CsNBR
	4neaStCU/TH6ymMFKOfZSJ0IdKMSydkqNUROJEDxPFITXe50auWlI4CDUy8x7AhJEIsouW3mESW
	CQBSrasKow97W4eCglNEORArHvPXqKUOdxHYp/uqMij6QfCFcmRngLxunhXx3cKG50Mk/l5l4YL
	75/VQn/I48f3xzDoaEai4DT6sWz4X0P/2uFEi1WCMfW0TURvmZR8Tzy6lO//lLr9tAKAFSw2B28
	zjUT0cJteZOnIzQV3T+2KdcwLtEU2jmokcaMrkJs9WSAPN/nBiC669e+nUv0zZ19eyNnQbyFzOA
	h575rYcp6vReijxVVts/60qS0WTAnyB80qwRp+Us48E5Yo5Bwmo/d8qZIySGb5Di9fn3VhwT91N
	1kfkuQQqbXZqlQZYJqJXiKLIXFQxy4WOkwE3we2Ra5QKKk+NEyCXkpQNPoBSjKUnr2eh9sIFqWh
	hx15oQ6PsPx4zBriDInfCQouKP7F08tC/TcZYys2f1Fn2p9zGXhkY4enDX54sQ7UQ+lMH7kljRe
	PmKbl/YfEb1B4e7xPCPmF9WHk
X-Received: by 2002:a05:7023:e58:10b0:1b7:7c8a:233b with SMTP id a92af1059eb24-1b855475878mr1990956c88.1.1797385632938;
        Tue, 15 Dec 2026 17:47:12 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm7452146c88.6.2026.12.15.17.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:47:12 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Connor Abbott <cwabbott0@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 10:47:05 +0900
Message-ID: <20261216014705.759-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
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

On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use the existing job fence to detect if an unmap on a different queue
> races ahead of a map job.  This way, any failed unmap is legitimately
> a kernel bug.

[...]

> @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
>  		dma_resv_add_fence(obj->resv, job->fence,
>  				   DMA_RESV_USAGE_KERNEL);
>  	}
> +
> +	list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> +		/*
> +		 * A VMA created by a remap step splitting an existing VMA
> +		 * will already hold a fence from the original VMA
> +		 */
> +		if (vma->map_fence)
> +			continue;
> +		vma->map_fence = dma_fence_get(job->fence);
> +	}
>  }

The original VMA only holds a fence until the job that created it is
freed, as msm_vma_job_free() clears map_fence then. After that, the
prev/next VMAs of a remap start with a NULL map_fence and get the
remap job's fence here, although that job does not map them: their
pages were mapped by the earlier job.

For example, with V mapped by a job that has since been freed: J1 on
queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
it fails with "out of order unmap!" and the VM is marked unusable. The
same happens when a map on one queue replaces part of V, and the rest
of V is unmapped on another queue.

Maybe prev/next could take over the original VMA's map_fence as it is,
NULL or not, and only get the job's fence when the original VMA was
created by the same job?

This is from reading the code; I haven't reproduced it.

Thanks,
Jiwoo Kim
